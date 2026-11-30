component accessors="true" extends="AbstractQueueProvider" {

	property name="schedulerService" inject="coldbox:schedulerService";
	property name="async" inject="coldbox:asyncManager";
	property name="log" inject="logbox:logger:{this}";
	property name="workerQueue";
	property name="properties";
	property name="executor";

	variables.uniqueID = createUUID();
	variables.currentExecutorCount = 0;
	variables.bulkInsertBatchSize = 100;
	variables.largeBulkValidated = false;

	function onDIComplete() {
		variables.log.debug( "Creating new DB Provider for cbq: #variables.uniqueID#" );
	}

	public DBProvider function setProperties( required struct properties ) {
		var bulkSize = arguments.properties.keyExists( "bulkInsertBatchSize" ) ? arguments.properties.bulkInsertBatchSize : 100;
		if ( !isSimpleValue( bulkSize ) || !isValid( "integer", bulkSize ) || bulkSize < 1 || bulkSize > 1000 ) {
			throw(
				type = "cbq.DBProvider.InvalidBulkInsertBatchSize",
				message = "bulkInsertBatchSize must be an integer between 1 and 1000."
			);
		}
		var pollInterval = arguments.properties.keyExists( "pollIntervalMilliseconds" ) ? arguments.properties.pollIntervalMilliseconds : 5000;
		if ( !isSimpleValue( pollInterval ) || !isValid( "integer", pollInterval ) || pollInterval <= 0 ) {
			throw(
				type = "cbq.DBProvider.InvalidPollInterval",
				message = "pollIntervalMilliseconds must be a positive integer."
			);
		}
		variables.pollIntervalMilliseconds = pollInterval;
		variables.bulkInsertBatchSize = bulkSize;
		variables.largeBulkValidated = false;
		variables.bulkSourcePaths = {};
		variables.properties = arguments.properties;
		variables.tableName = variables.properties.keyExists( "tableName" ) ? variables.properties.tableName : "cbq_jobs";
		variables.defaultQueryOptions = variables.properties.keyExists( "queryOptions" ) ? variables.properties.queryOptions : {};
		if ( variables.properties.keyExists( "datasource" ) ) {
			variables.defaultQueryOptions[ "datasource" ] = variables.properties.datasource;
		}
		return this;
	}

	/** PostgreSQL opt-in; five parameters per row exceed other engines' safe limits. */
	public numeric function getMaxBulkDispatchBatchSize() {
		if ( variables.bulkInsertBatchSize > 100 && !variables.largeBulkValidated ) {
			var grammar = newQuery().getGrammar();
			if ( structKeyExists( grammar, "getResolvedGrammar" ) ) {
				grammar = grammar.getResolvedGrammar();
			}
			// BoxLang may load the same stock source through a physical module alias.
			var grammarMetadata = getMetadata( grammar );
			var sameSource = structKeyExists( grammarMetadata, "path" ) &&
			compare(
				createObject( "java", "java.io.File" ).init( grammarMetadata.path ).getCanonicalPath(),
				createObject( "java", "java.io.File" )
					.init( expandPath( "/qb/models/Grammars/PostgresGrammar.cfc" ) )
					.getCanonicalPath()
			) == 0;
			if ( !isInstanceOf( grammar, "qb.models.Grammars.PostgresGrammar" ) && !sameSource ) {
				throw(
					type = "cbq.DBProvider.UnsupportedBulkInsertBatchSize",
					message = "bulkInsertBatchSize above 100 requires PostgreSQL."
				);
			}
			if ( variables.defaultQueryOptions.keyExists( "datasource" ) ) {
				cfdbinfo(
					type = "Version",
					name = "local.databaseInfo",
					datasource = variables.defaultQueryOptions.datasource
				);
			} else {
				cfdbinfo( type = "Version", name = "local.databaseInfo" );
			}
			if ( databaseInfo.DATABASE_PRODUCTNAME[ 1 ] != "PostgreSQL" ) {
				throw(
					type = "cbq.DBProvider.UnsupportedBulkInsertBatchSize",
					message = "bulkInsertBatchSize above 100 requires a PostgreSQL datasource."
				);
			}
			variables.largeBulkValidated = true;
		}
		return variables.bulkInsertBatchSize;
	}

	public any function listen( required WorkerPool pool ) {
		registerWorkerTask( arguments.pool );

		param variables.properties.cleanup = {};
		param variables.properties.cleanup.enabled = false;
		if ( variables.properties.cleanup.enabled ) {
			registerCleanupTask( arguments.pool );
		}
	}

	private any function registerWorkerTask( required WorkerPool pool ) {
		variables.log.debug( "Registering DB Task for Worker Pool [#arguments.pool.getUniqueId()#]" );

		var task = variables.schedulerService.getSchedulers()[ "cbScheduler@cbq" ]
			.task( "cbq:db-watcher:#arguments.pool.getUniqueId()#" )
			.call( createPollCallback( arguments.pool ) )
			.spacedDelay( variables.pollIntervalMilliseconds, "milliseconds" )
			.onSuccess( function( task, jobCount ) {
				if ( variables.log.canDebug() ) {
					variables.log.debug( "Finished fetching jobs from the db for Worker Pool [#pool.getUniqueId()#].  Total jobs retrieved: #jobCount.orElse( 0 )#" );
				}
			} )
			.onFailure( function( task, exception ) {
				if ( variables.log.canError() ) {
					variables.log.error(
						"Exception when fetching database jobs for Worker Pool [#pool.getUniqueId()#]: #exception.message#",
						{
							"pool" : pool.getMemento(),
							"exception" : arguments.exception
						}
					);
				}
			} )
			.when( function() {
				variables.log.debug(
					"Checking if we should fetch new database jobs for Worker Pool [#pool.getUniqueId()#].",
					{
						"currentExecutorCount" : pool.getCurrentExecutorCount(),
						"activeCount" : pool.getExecutor().getActiveCount(),
						"willRun" : pool.getCurrentExecutorCount() > 0 && pool.getExecutor().getActiveCount() < pool.getCurrentExecutorCount()
						// "forceRun" : forceRun
					}
				);

				// if ( forceRun ) {
				// 	variables.log.debug( "forceRun is true so we will fetch new database jobs and reset forceRun to false for Worker Pool [#pool.getUniqueId()#]." );
				// 	return true;
				// }

				return pool.getCurrentExecutorCount() > 0 &&
				pool.getExecutor().getActiveCount() < pool.getCurrentExecutorCount();
			} );

		variables.log.debug( "Starting DB Task for Worker Pool [#arguments.pool.getUniqueId()#]" );
	}

	private function function createPollCallback( required WorkerPool pool ) {
		if ( structKeyExists( server, "boxlang" ) ) {
			return new cbq.models.Providers.BoxLangQueuePoll().wrap( () => pollWorkerPool( pool ) );
		}

		// ColdBox supplies the application context on Lucee and Adobe. Only
		// the mapping update writes shared settings across these callbacks.
		var mappingLock = "cbq-db-poll-mappings-" & hash( getApplicationMetadata().name );
		return function() {
			lock name=mappingLock type="exclusive" timeout="30" {
				application.cbController.getModuleService().loadMappings();
			}
			return pollWorkerPool( pool );
		};
	}

	private numeric function pollWorkerPool( required WorkerPool pool ) {
		if ( variables.log.canDebug() ) {
			variables.log.debug( "Starting to fetch jobs from the db for Worker Pool [#pool.getUniqueId()#]" );
		}

		var capacity = pool.getCurrentExecutorCount() - pool.getExecutor().getActiveCount();
		transaction {
			var potentiallyOpenRecords = fetchPotentiallyOpenRecords( capacity, pool );
			if ( potentiallyOpenRecords.isEmpty() ) {
				return 0;
			}
			tryToLockRecords( potentiallyOpenRecords, pool );
		}

		var lockedRecords = fetchLockedRecords( capacity, pool );
		for ( var job in lockedRecords ) {
			processLockedRecord( job, pool );
		}
		return lockedRecords.len();
	}

	private any function registerCleanupTask( required WorkerPool pool ) {
		if ( isNull( variables.properties.cleanup.criteria ) ) {
			variables.properties.cleanup.criteria = function( qb, currentUnixTimestamp ) {
				qb.where( function( q ) {
					q.where(
						"completedDate",
						"<=",
						currentUnixTimestamp - ( 60 * 60 * 24 * 7 )
					); // one week
					q.orWhere(
						"failedDate",
						"<=",
						currentUnixTimestamp - ( 60 * 60 * 24 * 7 )
					); // one week
				} );
			};
		}

		variables.log.debug( "Registering DB Task for cleaning up completed and failed worker pool jobs [#arguments.pool.getUniqueId()#]" );

		var cleanupTask = variables.schedulerService.getSchedulers()[ "cbScheduler@cbq" ]
			.task( "cbq:db-cleanup-watcher:#arguments.pool.getUniqueId()#" )
			.call( function() {
				var deleteQuery = newQuery();
				variables.properties.cleanup.criteria( deleteQuery, getCurrentUnixTimestamp() );
				// These restrictions are added after to prevent any mistakes from the user erasing them.
				deleteQuery
					.table( variables.tableName )
					.where( function( q ) {
						q.whereNotNull( "completedDate" );
						q.orWhereNotNull( "failedDate" );
					} );
				return deleteQuery.delete( options = variables.defaultQueryOptions ).result.recordCount;
			} )
			.before( function() {
				if ( variables.log.canDebug() ) {
					variables.log.debug( "Starting to clean up completed and failed jobs from the db for Worker Pool [#pool.getUniqueId()#]" );
				}
			} )
			.onSuccess( function( task, deletedCount ) {
				if ( variables.log.canDebug() ) {
					variables.log.debug( "Finished cleaning up completed and failed jobs from the db for Worker Pool [#pool.getUniqueId()#]. Total jobs deleted: #deletedCount.orElse( 0 )#" );
				}
			} )
			.onFailure( function( task, exception ) {
				if ( variables.log.canError() ) {
					variables.log.error(
						"Exception when cleaning up completed and failed database jobs for Worker Pool [#pool.getUniqueId()#]: #exception.message#",
						{
							"pool" : pool.getMemento(),
							"exception" : arguments.exception
						}
					);
				}
			} );

		if ( isNull( variables.properties.cleanup.frequency ) ) {
			variables.properties.cleanup.frequency = function( task ) {
				task.everyDay();
			};
		}
		variables.properties.cleanup.frequency( cleanupTask );

		variables.log.debug( "Starting DB Task for cleaning up completed and failed worker pool jobs [#arguments.pool.getUniqueId()#]" );
	}

	private boolean function worksMultipleQueues( required WorkerPool pool ) {
		return isArray( arguments.pool.getQueue() );
	}

	private boolean function shouldWorkAllQueues( required WorkerPool pool ) {
		var queues = arguments.pool.getQueue();
		if ( !isArray( queues ) ) {
			return queues == "*";
		}
		return queues.filter( ( queue ) => queue == "*" ).len() > 0;
	}

	private string function generateQueuePriorityOrderBy( required WorkerPool pool ) {
		var queues = arguments.pool.getQueue();
		if ( !isArray( queues ) ) {
			return;
		}

		var whenStatements = queues
			.filter( ( queue ) => queue != "*" )
			.map( ( queue, i, arr ) => "WHEN queue = '#queue#' THEN #arr.len() - i + 1#" );
		return "CASE #whenStatements.toList( " " )# ELSE 0 END DESC";
	}

	public any function push(
		required string queueName,
		required AbstractJob job,
		numeric delay = 0,
		numeric attempts = 0
	) {
		var jobPayload = buildJobPayload( argumentCollection = arguments );
		newQuery().table( variables.tableName ).insert( jobPayload, variables.defaultQueryOptions );
		return this;
	}

	/** Each job remains a separate row; the caller owns transaction boundaries. */
	public any function pushMany( required array entries ) {
		var batchSize = getMaxBulkDispatchBatchSize();
		var rows = [];
		for ( var entry in arguments.entries ) {
			rows.append( buildJobPayload( argumentCollection = entry ) );
			// The default stays below SQL Server/SQLite limits; larger batches require PostgreSQL.
			if ( rows.len() == batchSize ) {
				insertBulkRows( rows );
				rows = [];
			}
		}
		if ( rows.len() ) {
			insertBulkRows( rows );
		}
		return this;
	}

	/** Only the explicit PostgreSQL opt-in may avoid per-cell binding compilation. */
	private void function insertBulkRows( required array rows ) {
		var query = newQuery().table( variables.tableName );
		if ( variables.bulkInsertBatchSize > 100 && supportsRecordsetInsert( query ) ) {
			var packed = [];
			var integerChecks = {};
			for ( var row in arguments.rows ) {
				if (
					!isStruct( row.queue ) || !isStruct( row.payload ) || !isStruct( row.attempts ) ||
					( row.queue.null ?: false ) || ( row.payload.null ?: false ) || ( row.attempts.null ?: false ) ||
					isNull( row.queue.value ) || isNull( row.payload.value ) || isNull( row.attempts.value ) || isNull(
						row.availableDate
					) || isNull( row.createdDate ) ||
					!variables.bulkStringClass.isInstance( row.queue.value ) || !variables.bulkStringClass.isInstance(
						row.payload.value
					) ||
					!isWholeBigint( row.attempts.value, integerChecks ) || !isWholeBigint(
						row.availableDate,
						integerChecks
					) || !isWholeBigint( row.createdDate, integerChecks )
				) {
					query.insert( arguments.rows, variables.defaultQueryOptions );
					return;
				}
				packed.append( {
					"ordinal" : packed.len() + 1,
					"queue" : row.queue.value,
					"attempts" : toString( row.attempts.value ),
					"availableDate" : toString( row.availableDate ),
					"createdDate" : toString( row.createdDate ),
					"payload" : row.payload.value
				} );
			}
			var encoded = serializeJSON( packed );
			if ( len( encoded ) <= 8388608 && len( charsetDecode( encoded, "UTF-8" ) ) <= 8388608 ) {
				var source = query
					.newQuery()
					.fromRaw(
						'JSONB_TO_RECORDSET(CAST(? AS JSONB)) AS cbq_input(ordinal BIGINT,queue TEXT,attempts BIGINT,"availableDate" BIGINT,"createdDate" BIGINT,payload TEXT)',
						[
							{
								"value" : encoded,
								"cfsqltype" : "varchar",
								"null" : false,
								"list" : false
							}
						]
					)
					.select( [
						"queue",
						"attempts",
						"availableDate",
						"createdDate",
						"payload"
					] )
					.orderBy( "ordinal" );
				query.insertUsing(
					source = source,
					columns = [
						"queue",
						"attempts",
						"availableDate",
						"createdDate",
						"payload"
					],
					options = variables.defaultQueryOptions
				);
				return;
			}
		}
		query.insert( arguments.rows, variables.defaultQueryOptions );
	}

	private boolean function isWholeBigint( required any value, required struct checked ) {
		if ( !isSimpleValue( arguments.value ) ) {
			return false;
		}
		var text = toString( arguments.value );
		if ( structKeyExists( arguments.checked, text ) ) {
			return arguments.checked[ text ];
		}
		if ( !reFind( "^-?[0-9]{1,19}$", text ) ) {
			arguments.checked[ text ] = false;
			return false;
		}
		var negative = left( text, 1 ) == "-";
		var magnitude = negative ? mid( text, 2, len( text ) ) : text;
		arguments.checked[ text ] = len( magnitude ) < 19 || compare(
			magnitude,
			negative ? "9223372036854775808" : "9223372036854775807"
		) <= 0;
		return arguments.checked[ text ];
	}

	/** Source identity rejects custom subclasses; the public builder still owns compilation and execution. */
	private boolean function supportsRecordsetInsert( required any query ) {
		if ( !sameBulkSource( arguments.query, "qb.models.Query.QueryBuilder" ) ) {
			return false;
		}
		var grammar = arguments.query.getGrammar();
		if ( structKeyExists( grammar, "getResolvedGrammar" ) ) {
			grammar = grammar.getResolvedGrammar();
		}
		if (
			!sameBulkSource( grammar, "qb.models.Grammars.PostgresGrammar" ) || !sameBulkSource(
				arguments.query.getUtils(),
				"qb.models.Query.QueryUtils"
			)
		) {
			return false;
		}
		var formatter = arguments.query.getColumnFormatter();
		if ( isNull( formatter ) || !isCustomFunction( formatter ) || isClosure( formatter ) ) {
			return false;
		}
		var metadata = getMetadata( formatter );
		if (
			compareNoCase( metadata.name ?: "", "identityColumnFormatter" ) != 0 || compareNoCase(
				metadata.access ?: "",
				"private"
			) != 0
		) {
			return false;
		}
		if ( !sameBulkSource( formatter, "qb.models.Query.QueryBuilder" ) ) {
			return false;
		}
		if ( !structKeyExists( variables, "bulkStringClass" ) ) {
			variables.bulkStringClass = createObject( "java", "java.lang.Class" ).forName( "java.lang.String" );
		}
		return true;
	}

	private boolean function sameBulkSource( required any instance, required string mapping ) {
		var path = "";
		if ( structKeyExists( server, "boxlang" ) ) {
			try {
				if ( !structKeyExists( variables, "bulkRunnablePath" ) ) {
					variables.bulkRunnableClass = createObject( "java", "java.lang.Class" ).forName( "ortus.boxlang.runtime.runnables.IBoxRunnable" );
					variables.bulkRunnablePath = variables.bulkRunnableClass.getMethod(
						"getRunnablePath",
						javacast( "java.lang.Class[]", [] )
					);
				}
				if ( variables.bulkRunnableClass.isInstance( arguments.instance ) ) {
					path = variables.bulkRunnablePath
						.invoke( arguments.instance, javacast( "java.lang.Object[]", [] ) )
						.absolutePath()
						.toString();
				}
			} catch ( any unavailableNativePath ) {
				// Portable engines and older kernels keep their metadata source-path check.
			}
		}
		if ( !len( path ) ) {
			if ( structKeyExists( server, "lucee" ) && isCustomFunction( arguments.instance ) ) {
				try {
					if ( !structKeyExists( variables, "bulkUDFPageSource" ) ) {
						variables.bulkUDFClass = createObject( "java", "java.lang.Class" ).forName( "lucee.runtime.type.UDF" );
						variables.bulkUDFPageSource = variables.bulkUDFClass.getMethod(
							"getPageSource",
							javacast( "java.lang.Class[]", [] )
						);
					}
					if ( variables.bulkUDFClass.isInstance( arguments.instance ) ) {
						path = variables.bulkUDFPageSource
							.invoke( arguments.instance, javacast( "java.lang.Object[]", [] ) )
							.getPhyscalFile()
							.getCanonicalPath();
					}
				} catch ( any unavailableFunctionSource ) {
					// An unprovable formatter source retains the typed insert path.
				}
			}
		}
		if ( !len( path ) ) {
			path = getMetadata( arguments.instance ).path ?: "";
		}
		if ( !len( path ) ) {
			return false;
		}
		if ( !structKeyExists( variables.bulkSourcePaths, arguments.mapping ) ) {
			var expected = expandPath( "/" & replace( arguments.mapping, ".", "/", "all" ) & ".cfc" );
			if ( !fileExists( expected ) ) {
				return false;
			}
			variables.bulkSourcePaths[ arguments.mapping ] = createObject( "java", "java.io.File" )
				.init( expected )
				.getCanonicalPath();
		}
		return compare(
			createObject( "java", "java.io.File" ).init( path ).getCanonicalPath(),
			variables.bulkSourcePaths[ arguments.mapping ]
		) == 0;
	}

	private struct function buildJobPayload(
		required string queueName,
		required AbstractJob job,
		numeric delay = 0,
		numeric attempts = 0
	) {
		var jobPayload = {
			"queue" : {
				"value" : arguments.queueName,
				"cfsqltype" : "varchar"
			},
			"attempts" : {
				"value" : arguments.attempts,
				"cfsqltype" : "bigint"
			},
			"availableDate" : getCurrentUnixTimestamp( arguments.delay ),
			"createdDate" : getCurrentUnixTimestamp(),
			"payload" : {
				"value" : serializeJSON( arguments.job.getMemento() ),
				"cfsqltype" : "varchar"
			}
		};

		if ( variables.log.canDebug() ) {
			variables.log.debug( "Pushing job to #arguments.queueName# queue.", jobPayload );
		}
		return jobPayload;
	}

	public function function startWorker( required WorkerPool pool ) {
		variables.log.debug( "Starting DB worker." );

		if ( arguments.pool.getCurrentExecutorCount() == 0 ) {
			variables.log.debug( "Enabling the DB Task." );
		}

		arguments.pool.incrementCurrentExecutorCount();
		var increasedPoolSize = javacast( "int", arguments.pool.getCurrentExecutorCount() );
		arguments.pool
			.getExecutor()
			.getNative()
			.setMaximumPoolSize( increasedPoolSize );
		arguments.pool
			.getExecutor()
			.getNative()
			.setCorePoolSize( increasedPoolSize );
		variables.log.debug( "New DB worker count is #increasedPoolSize#." );

		return function() {
			variables.log.debug( "Disabling a DB worker." );
			pool.decrementCurrentExecutorCount();
			var current = pool.getExecutor().getCorePoolSize();
			var decreasedPoolSize = javacast( "int", current - 1 );
			if ( current > 1 ) {
				pool.getExecutor()
					.getNative()
					.setCorePoolSize( decreasedPoolSize );
				pool.getExecutor()
					.getNative()
					.setMaximumPoolSize( decreasedPoolSize );
			}
			variables.log.debug( "New DB worker count is #decreasedPoolSize#." );
			if ( pool.getCurrentExecutorCount() == 0 ) {
				variables.log.debug( "All DB workers stopped. Disabling the DB Task." );
			}
		};
	}

	public boolean function supportsMultipleQueues() {
		return true;
	}

	private void function processLockedRecord( required any record, required WorkerPool pool ) {
		try {
			var jobCFC = variables.deserializeJob(
				arguments.record.payload,
				arguments.record.id,
				arguments.record.attempts
			);
		} catch ( cbq.InvalidJobMapping e ) {
			var invalidJob = variables.wirebox.getInstance( "NonExecutableJob@cbq" );
			invalidJob.applyMemento( deserializeJSON( arguments.record.payload ) );
			invalidJob.setId( arguments.record.id );
			invalidJob.setMapping( "[missing mapping]" );
			invalidJob.setCurrentAttempt( arguments.record.attempts );
			invalidJob.setProviderContext( {
				"attempt" : arguments.record.attempts,
				"awaitingExecution" : true
			} );
			markJobFailed( invalidJob, arguments.pool, e );
			return;
		} catch ( cbq.UnknownJobMapping e ) {
			// No execution has started. Release only this fetched reservation so
			// another worker can handle it, without consuming an attempt.
			newQuery()
				.table( variables.tableName )
				.where( "id", arguments.record.id )
				.where( "reservedBy", arguments.pool.getUniqueId() )
				.whereNull( "reservedDate" )
				.whereNull( "completedDate" )
				.whereNull( "failedDate" )
				.where(
					"attempts",
					{
						"value" : arguments.record.attempts,
						"sqltype" : "bigint"
					}
				)
				.update(
					values = {
						"reservedBy" : {
							"value" : "",
							"null" : true,
							"nulls" : true
						}
					},
					options = variables.defaultQueryOptions
				);
			log.warn(
				"Worker pool [#arguments.pool.getUniqueId()#] cannot handle job [#arguments.record.id#]: #e.message#",
				{
					"queue" : arguments.record.queue,
					"jobId" : arguments.record.id,
					"pool" : arguments.pool.getUniqueId()
				}
			);
			return;
		}

		jobCFC.setProviderContext( {
			"attempt" : arguments.record.attempts,
			"awaitingExecution" : true
		} );
		var jobMaxAttempts = getMaxAttemptsForJob( jobCFC, arguments.pool );
		if ( jobMaxAttempts != 0 && arguments.record.attempts >= jobMaxAttempts ) {
			if ( log.canWarn() ) {
				log.warn(
					"Job ###jobCFC.getId()# already has #arguments.record.attempts# attempts (max #jobMaxAttempts#). Marking as failed without further retry.",
					{ "job" : jobCFC.getMemento() }
				);
			}
			markJobFailed(
				jobCFC,
				arguments.pool,
				buildMaxAttemptsReachedException( jobCFC, jobMaxAttempts )
			);
			return;
		}

		if ( !incrementJobAttempts( jobCFC, arguments.pool ) ) {
			return;
		}
		jobCFC.setProviderContext( {
			"attempt" : arguments.record.attempts + 1,
			"awaitingExecution" : false
		} );
		variables.marshalJob(
			job = jobCFC,
			pool = arguments.pool,
			afterJobHook = () => {
			}
		);
	}

	private boolean function incrementJobAttempts( required AbstractJob job, required WorkerPool pool ) {
		if ( log.canDebug() ) {
			log.debug( "Reserving job ###arguments.job.getId()#" );
		}
		var reservation = newQuery()
			.table( variables.tableName )
			.where( "id", arguments.job.getId() )
			.where( "reservedBy", arguments.pool.getUniqueId() )
			.whereNull( "reservedDate" )
			.whereNull( "completedDate" )
			.whereNull( "failedDate" )
			.where(
				"attempts",
				{
					"value" : arguments.job.getCurrentAttempt(),
					"sqltype" : "bigint"
				}
			)
			.update(
				values = {
					"reservedDate" : getCurrentUnixTimestamp(),
					"availableDate" : getCurrentUnixTimestamp( getTimeoutForJob( arguments.job, arguments.pool ) ),
					"attempts" : {
						"value" : arguments.job.getCurrentAttempt() + 1,
						"sqltype" : "bigint"
					}
				},
				options = variables.defaultQueryOptions
			);
		if ( log.canDebug() ) {
			log.debug( "Reserved job ###arguments.job.getId()#" );
		}
		return reservation.result.recordCount == 1;
	}

	private void function afterJobRun( required AbstractJob job, required WorkerPool pool ) {
		ownedJobQuery(
			arguments.job.getId(),
			arguments.pool,
			arguments.job
		).update( values = { "completedDate" : getCurrentUnixTimestamp() }, options = variables.defaultQueryOptions );
	}

	private void function afterJobFailed(
		required any id,
		AbstractJob job,
		WorkerPool pool
	) {
		ownedJobQuery( argumentCollection = arguments ).update(
			values = { "failedDate" : getCurrentUnixTimestamp() },
			options = variables.defaultQueryOptions
		);
	}

	public void function forceFailJob(
		required any id,
		WorkerPool pool,
		AbstractJob job
	) {
		if ( !isNull( arguments.job ) ) {
			ownedJobQuery( argumentCollection = arguments ).update(
				values = { "failedDate" : getCurrentUnixTimestamp() },
				options = variables.defaultQueryOptions
			);
			return;
		}
		// Preserve the explicit ID-only administrative fallback contract.
		newQuery()
			.table( variables.tableName )
			.where( "id", arguments.id )
			.update( values = { "failedDate" : getCurrentUnixTimestamp() }, options = variables.defaultQueryOptions );
	}

	private any function ownedJobQuery(
		required any id,
		WorkerPool pool,
		AbstractJob job
	) {
		var query = newQuery()
			.table( variables.tableName )
			.where( "id", arguments.id )
			.whereNull( "completedDate" )
			.whereNull( "failedDate" );
		if ( !isNull( arguments.pool ) ) {
			query.where( "reservedBy", arguments.pool.getUniqueId() );
		}
		if ( !isNull( arguments.job ) ) {
			var context = arguments.job.getProviderContext() ?: {};
			query.where(
				"attempts",
				{
					"value" : context.keyExists( "attempt" ) ? context.attempt : arguments.job.getCurrentAttempt(),
					"sqltype" : "bigint"
				}
			);
			if ( context.awaitingExecution ?: false ) {
				query.whereNull( "reservedDate" );
			} else {
				// A reclaimed-but-not-started row still has the previous count.
				// Its cleared reservedDate fences callbacks from that execution.
				query.whereNotNull( "reservedDate" );
			}
		}
		return query;
	}

	private any function buildMaxAttemptsReachedException( required AbstractJob job, required numeric maxAttempts ) {
		try {
			throw(
				type = "cbq.MaxAttemptsReached",
				message = "Job ###arguments.job.getId()# exceeded maximum attempts (#arguments.maxAttempts#) before execution."
			);
		} catch ( any e ) {
			return e;
		}
	}

	public void function releaseJob( required AbstractJob job, required WorkerPool pool ) {
		// The current execution was already counted by processLockedRecord/marshalJob.
		ownedJobQuery(
			arguments.job.getId(),
			arguments.pool,
			arguments.job
		).update(
			values = {
				"queue" : getQueueForJob( arguments.job, arguments.pool ),
				"payload" : serializeJSON( job.getMemento() ),
				"attempts" : {
					"value" : arguments.job.getCurrentAttempt(),
					"sqltype" : "bigint"
				},
				"reservedBy" : {
					"value" : "",
					"null" : true,
					"nulls" : true
				},
				"availableDate" : getCurrentUnixTimestamp( getBackoffForJob( arguments.job, arguments.pool ) ),
				"reservedDate" : {
					"cfsqltype" : "cf_sql_bigint",
					"value" : "",
					"null" : true,
					"nulls" : true
				},
				"lastReleasedDate" : getCurrentUnixTimestamp()
			},
			options = variables.defaultQueryOptions
		);
	}

	private array function fetchPotentiallyOpenRecords( required numeric capacity, required WorkerPool pool ) {
		if ( log.canDebug() ) {
			log.debug( "Fetching up to #capacity# potentially open record(s) [Worker Pool #pool.getUniqueId()#]." );
		}

		var builder = newQuery();
		var ids = builder
			.from( variables.tableName )
			.limit( arguments.capacity )
			.lockForUpdate( skipLocked = true )
			.when( !shouldWorkAllQueues( arguments.pool ), ( q ) => q.whereIn( "queue", pool.getQueue() ) )
			.where( ( q ) => {
				q.whereNull( "completedDate" );
				q.whereNull( "failedDate" );
			} )
			.where( ( q1 ) => {
				// is available
				q1.where( ( q2 ) => {
					q2.whereNull( "reservedDate" )
						.whereNull( "reservedBy" )
						.where(
							"availableDate",
							"<=",
							variables.getCurrentUnixTimestamp()
						);
				} );
				// past the job's own timeout (availableDate was set to now + jobTimeout at reservation time)
				q1.orWhere( ( q2 ) => {
					q2.whereNotNull( "reservedDate" )
						.where(
							"availableDate",
							"<=",
							variables.getCurrentUnixTimestamp()
						);
				} );
				// reserved by a worker but never released
				q1.orWhere( ( q3 ) => {
					q3.whereNull( "reservedDate" )
						.whereNotNull( "reservedBy" )
						.where(
							"availableDate",
							"<=",
							variables.getCurrentUnixTimestamp()
						);
				} );
			} )
			.orderByRaw(
				"CASE WHEN #builder.getGrammar().wrapValue( "reservedBy" )# = ? THEN 1 ELSE 2 END ASC",
				[ arguments.pool.getUniqueId() ]
			)
			.when( worksMultipleQueues( arguments.pool ), ( q ) => {
				q.orderByRaw( generateQueuePriorityOrderBy( pool ) )
			} )
			.orderByAsc( "id" )
			.values( column = "id", options = variables.defaultQueryOptions );

		if ( log.canDebug() ) {
			log.debug(
				"Found #arrayLen( ids )# potentially open record(s) to lock [Worker Pool #pool.getUniqueId()#].",
				{ "ids" : ids }
			);
		}

		return ids;
	}

	private void function tryToLockRecords( required array ids, required WorkerPool pool ) {
		if ( log.canDebug() ) {
			log.debug(
				"Attempting to lock #arrayLen( ids )# record(s) for Worker Pool #pool.getUniqueId()#.",
				{ "ids" : ids }
			);
		}

		var result = newQuery()
			.table( variables.tableName )
			.whereIn( "id", arguments.ids )
			.where( ( q ) => {
				q.whereNull( "completedDate" );
				q.whereNull( "failedDate" );
			} )
			.where( ( q ) => {
				q.where( ( q2 ) => {
						q2.whereNull( "reservedBy" );
						q2.whereNull( "reservedDate" );
					} )
					.orWhere( ( q2 ) => {
						q2.whereNotNull( "reservedDate" )
							.where(
								"availableDate",
								"<=",
								variables.getCurrentUnixTimestamp()
							);
					} )
					.orWhere( ( q2 ) => {
						q2.whereNotNull( "reservedBy" )
							.whereNull( "reservedDate" )
							.where(
								"availableDate",
								"<=",
								variables.getCurrentUnixTimestamp()
							);
					} );
			} )
			.update(
				values = {
					"reservedBy" : arguments.pool.getUniqueId(),
					"reservedDate" : {
						"value" : "",
						"cfsqltype" : "cf_sql_bigint",
						"null" : true,
						"nulls" : true
					}
				},
				options = variables.defaultQueryOptions
			)
			.result;

		if ( log.canDebug() ) {
			log.debug(
				"Attempted to lock #arrayLen( ids )# record(s). Actually locked #result.recordCount# record(s).",
				{
					"attemptedIds" : ids,
					"workerPool" : pool.getUniqueId()
				}
			);
		}
	}

	private array function fetchLockedRecords( required numeric capacity, required WorkerPool pool ) {
		if ( log.canDebug() ) {
			log.debug( "Fetching up to #arguments.capacity# locked record(s) for Worker Pool #pool.getUniqueId()#." );
		}

		var records = newQuery()
			.from( variables.tableName )
			.limit( arguments.capacity )
			.when( !shouldWorkAllQueues( pool ), ( q ) => q.whereIn( "queue", pool.getQueue() ) )
			.where( ( q ) => {
				q.whereNull( "completedDate" );
				q.whereNull( "failedDate" );
			} )
			.where( "reservedBy", pool.getUniqueId() )
			.whereNull( "reservedDate" )
			.when( worksMultipleQueues( pool ), ( q ) => {
				q.orderByRaw( generateQueuePriorityOrderBy( pool ) )
			} )
			.orderByAsc( "id" )
			.get( options = variables.defaultQueryOptions );

		if ( log.canDebug() ) {
			log.debug(
				"Fetched #arrayLen( records )# locked record(s) for Worker Pool #pool.getUniqueId()#.",
				{ "records" : records }
			);
		}

		return records;
	}

	/** Read the configured database queue without reserving jobs or starting workers. */
	public struct function getQueueHealth( required any queue ) {
		var queryFactory = function() {
			return newQuery();
		};
		var snapshotAdapter = new cbq.models.Telemetry.DatabaseQueueSnapshot(
			queryFactory = queryFactory,
			table = variables.tableName,
			queryOptions = variables.defaultQueryOptions
		);
		return snapshotAdapter.snapshot( arguments.queue );
	}

	public QueryBuilder function newQuery() provider="QueryBuilder@qb" {
	}

}
