/** Preserve complete exception diagnostics in failed-job records. */
component {

	function up( schema ) {
		schema.alter( "cbq_failed_jobs", function( t ) {
			t.modifyColumn( "exceptionType", t.longText( "exceptionType" ).nullable() );
			t.modifyColumn( "exceptionMessage", t.longText( "exceptionMessage" ) );
			t.modifyColumn( "exceptionDetail", t.longText( "exceptionDetail" ).nullable() );
		} );
	}

	function down( schema ) {
		schema.alter( "cbq_failed_jobs", function( t ) {
			t.modifyColumn( "exceptionType", t.string( "exceptionType" ).nullable() );
			t.modifyColumn( "exceptionMessage", t.string( "exceptionMessage" ) );
			t.modifyColumn( "exceptionDetail", t.string( "exceptionDetail" ).nullable() );
		} );
	}

}
