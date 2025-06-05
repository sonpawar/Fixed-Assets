BEGIN

	/********************************************************************************
	JIRA: APPIAN-15198
	Created By: Sonal
	Created On: 05/06/2025
	*********************************************************************************/	

	/*Implementation*/

	DELETE FROM `FA_STG_DISPOSAL_NOTE_ASSETS` WHERE `PROCESS_ID` = IN_PROCESS_ID;
	DELETE FROM `FA_STG_DISPOSAL_NOTE_TOTAL_COSTS` WHERE `PROCESS_ID` = IN_PROCESS_ID;

END