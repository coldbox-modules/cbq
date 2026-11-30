component singleton accessors="true" {

	property name="javaInstant" inject="java:java.time.Instant";
	property name="qb" inject="provider:QueryBuilder@qb";

	property
		name="properties"
		type="struct"
		inject="coldbox:moduleSettings:cbq:batchRepositoryProperties";
	property name="defaultQueryOptions" type="struct";
	property name="batchTableName" default="cbq_batches";

	public DBBatchRepository function init() {
		variables.timeBasedUUIDGenerator = createObject( "java", "com.fasterxml.uuid.Generators" ).timeBasedGenerator();
		variables.defaultQueryOptions = {};
		return this;
	}

	function onDIComplete() {
		setProperties( variables.properties );
	}

	public DBBatchRepository function setProperties( required struct properties ) {
		variables.properties = arguments.properties;
		variables.batchTableName = variables.properties.keyExists( "tableName" ) ? variables.properties.tableName : "cbq_batches";
		variables.defaultQueryOptions = {};
		if ( variables.properties.keyExists( "queryOptions" ) ) {
			structAppend( variables.defaultQueryOptions, variables.properties.queryOptions );
		}
		if (
			variables.properties.keyExists( "datasource" ) && (
				!isSimpleValue( variables.properties.datasource ) || variables.properties.datasource != ""
			)
		) {
			variables.defaultQueryOptions[ "datasource" ] = variables.properties.datasource;
		}
		return this;
	}

	public Batch function find( required string id ) {
		var data = qb
			.from( variables.batchTableName )
			.where( "id", arguments.id )
			.first( options = variables.defaultQueryOptions )

		if ( structIsEmpty( data ) ) {
			throw( type = "cbq.BatchNotFound", message = "No batch found for id [#arguments.id#]" );
		}

		return toBatch( data );
	}

	public Batch function store( required PendingBatch batch ) {
		var id = variables.timeBasedUUIDGenerator.generate().toString();
		var batchName = arguments.batch.getName();
		if ( isNull( batchName ) || !isSimpleValue( batchName ) ) {
			batchName = "";
		}

		qb.table( variables.batchTableName )
			.insert(
				values = {
					"id" : id,
					"name" : batchName,
					"totalJobs" : 0,
					"pendingJobs" : 0,
					"successfulJobs" : 0,
					"failedJobs" : 0,
					"failedJobIds" : "[]",
					"processedJobIds" : "[]",
					"options" : serializeJSON( arguments.batch.getOptions() ),
					"createdDate" : variables.getCurrentUnixTimestamp()
				},
				options = variables.defaultQueryOptions
			);

		return variables.find( id );
	}

	public void function delete( required string id ) {
		qb.table( variables.batchTableName )
			.where( "id", arguments.id )
			.delete( options = variables.defaultQueryOptions );
	}

	public void function incrementTotalJobs( required string id, required numeric count ) {
		var builder = qb.table( variables.batchTableName );
		var grammar = builder.getGrammar();
		var totalJobsColumn = grammar.wrapValue( "totalJobs" );
		var pendingJobsColumn = grammar.wrapValue( "pendingJobs" );
		builder
			.where( "id", arguments.id )
			.update(
				values = {
					"totalJobs" : qb.raw( "#totalJobsColumn# + #arguments.count#" ),
					"pendingJobs" : qb.raw( "#pendingJobsColumn# + #arguments.count#" ),
					"completedDate" : { "value" : 0, "null" : true }
				},
				options = variables.defaultQueryOptions
			);
	}

	public struct function decrementPendingJobs( required string batchId, required any jobId ) {
		transaction {
			var data = qb
				.from( variables.batchTableName )
				.where( "id", arguments.batchId )
				.lockForUpdate()
				.first( options = variables.defaultQueryOptions );

			if ( structIsEmpty( data ) ) {
				throw( type = "cbq.BatchNotFound", message = "No batch found for id [#arguments.batchId#]" );
			}

			var processedJobIds = isNull( data.processedJobIds ) || data.processedJobIds == "" ? [] : deserializeJSON(
				data.processedJobIds
			);
			// Existing failed IDs also protect batches created before this migration.
			if (
				data.pendingJobs <= 0 || processedJobIds.find( toString( arguments.jobId ) ) || deserializeJSON(
					data.failedJobIds
				).find( toString( arguments.jobId ) )
			) {
				return {
					"pendingJobs" : data.pendingJobs,
					"failedJobs" : data.failedJobs,
					"recorded" : false,
					"allJobsHaveRanExactlyOnce" : false
				};
			}
			processedJobIds.append( toString( arguments.jobId ) );

			var updatedValues = {
				"processedJobIds" : {
					"value" : serializeJSON( processedJobIds ),
					"cfsqltype" : "CF_SQL_LONGVARCHAR"
				},
				"pendingJobs" : data.pendingJobs - 1,
				"successfulJobs" : data.successfulJobs + 1,
				"failedJobs" : data.failedJobs
			};

			qb.table( variables.batchTableName )
				.where( "id", arguments.batchId )
				.update( values = updatedValues, options = variables.defaultQueryOptions );

			return {
				"pendingJobs" : data.pendingJobs - 1,
				"failedJobs" : data.failedJobs,
				"recorded" : true,
				"allJobsHaveRanExactlyOnce" : ( data.pendingJobs - 1 ) == 0
			};
		}
	}

	public struct function incrementFailedJobs( required string batchId, required any jobId ) {
		transaction {
			var data = qb
				.from( variables.batchTableName )
				.where( "id", arguments.batchId )
				.lockForUpdate()
				.first( options = variables.defaultQueryOptions );

			if ( structIsEmpty( data ) ) {
				throw( type = "cbq.BatchNotFound", message = "No batch found for id [#arguments.batchId#]" );
			}

			var processedJobIds = isNull( data.processedJobIds ) || data.processedJobIds == "" ? [] : deserializeJSON(
				data.processedJobIds
			);
			// Existing failed IDs also protect batches created before this migration.
			if (
				data.pendingJobs <= 0 || processedJobIds.find( toString( arguments.jobId ) ) || deserializeJSON(
					data.failedJobIds
				).find( toString( arguments.jobId ) )
			) {
				return {
					"pendingJobs" : data.pendingJobs,
					"failedJobs" : data.failedJobs,
					"recorded" : false,
					"allJobsHaveRanExactlyOnce" : false
				};
			}
			processedJobIds.append( toString( arguments.jobId ) );

			var updatedValues = {
				"processedJobIds" : {
					"value" : serializeJSON( processedJobIds ),
					"cfsqltype" : "CF_SQL_LONGVARCHAR"
				},
				"pendingJobs" : data.pendingJobs - 1,
				"failedJobs" : data.failedJobs + 1,
				"failedJobIds" : serializeJSON( deserializeJSON( data.failedJobIds ).append( arguments.jobId ) )
			};

			qb.table( variables.batchTableName )
				.where( "id", arguments.batchId )
				.update( values = updatedValues, options = variables.defaultQueryOptions );

			return {
				"pendingJobs" : data.pendingJobs - 1,
				"failedJobs" : data.failedJobs + 1,
				"recorded" : true,
				"allJobsHaveRanExactlyOnce" : ( data.pendingJobs - 1 ) == 0
			};
		}
	}

	/**
	 * TODO: completing a batch doesn't do anything to jobs added after the batch was marked as completed
	 * There should be some sort of exception thrown or something when adding jobs to a completed or cancelled batch.
	 *
	 * @id
	 */
	public void function markAsFinished( required string id ) {
		qb.table( variables.batchTableName )
			.where( "id", arguments.id )
			.update( values = { "completedDate" : getCurrentUnixTimestamp() }, options = variables.defaultQueryOptions );
	}

	/**
	 * TODO: cancelling a batch doesn't do anything to the jobs on the batch or the lifecycle methods
	 *
	 * @id
	 */
	public void function cancel( required string id ) {
		qb.table( variables.batchTableName )
			.where( "id", arguments.id )
			.update(
				values = {
					"cancelledDate" : getCurrentUnixTimestamp(),
					"completedDate" : getCurrentUnixTimestamp()
				},
				options = variables.defaultQueryOptions
			);
	}

	public Batch function toBatch( required struct data ) {
		var batch = newBatch();
		batch.setRepository( this );
		batch.setId( data.id );
		batch.setName( data.name );
		batch.setTotalJobs( data.totalJobs );
		batch.setPendingJobs( data.pendingJobs );
		batch.setFailedJobs( data.failedJobs );
		batch.setSuccessfulJobs( data.successfulJobs );
		batch.setFailedJobIds( deserializeJSON( data.failedJobIds ) );
		batch.setOptions( deserializeJSON( data.options ) );
		batch.setCreatedDate( data.createdDate );
		batch.setCancelledDate( data.cancelledDate != "" ? data.cancelledDate : javacast( "null", "" ) );
		batch.setCompletedDate( data.completedDate != "" ? data.completedDate : javacast( "null", "" ) );
		return batch;
	}

	/**
	 * Get the "available at" UNIX timestamp.
	 *
	 * @delay  The delay, in seconds, to add to the current timestamp
	 * @return int
	 */
	public numeric function getCurrentUnixTimestamp( numeric delay = 0 ) {
		return variables.javaInstant.now().getEpochSecond() + arguments.delay;
	}

	public Batch function newBatch() provider="Batch@cbq" {
	}

}
