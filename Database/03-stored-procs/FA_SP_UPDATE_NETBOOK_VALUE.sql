/*START - FA_SP_UPDATE_NETBOOK_VALUE*/

DELIMITER $$
DROP PROCEDURE IF EXISTS FA_SP_UPDATE_NETBOOK_VALUE;$$
CREATE DEFINER=`dbadmin`@`%` PROCEDURE `FA_SP_UPDATE_NETBOOK_VALUE`(OUT `OUT_IS_EXECUTION_COMPLETE` TINYINT, OUT `OUT_ERROR_MESSAGE` VARCHAR(4000))


	/********************************************************************************
	JIRA: DAIOAUTL-2958
	Created By: Sonal
	Created On: 22/08/2025
	*********************************************************************************/	
	
	
BEGIN
    DECLARE row_count INT;
    DECLARE invalid_count INT;

    -- Check if staging table is empty
    SELECT COUNT(*) INTO row_count FROM FA_STG_ASSET_NETBOOK_VALUE;

    IF row_count = 0 THEN
        SET OUT_ERROR_MESSAGE = 'No rows found to update Netbook Value.';
    ELSE
        -- Validate NETBOOK_VALUE is numeric
        SELECT COUNT(*) INTO invalid_count
        FROM FA_STG_ASSET_NETBOOK_VALUE
        WHERE NETBOOK_VALUE REGEXP '[^0-9.]' OR NETBOOK_VALUE = '';

        IF invalid_count > 0 THEN
            SET OUT_ERROR_MESSAGE = 'Validation failed: NETBOOK_VALUE contains non-numeric characters.';
        ELSE
            -- Proceed with update
            UPDATE FA_ASSET
            JOIN FA_STG_ASSET_NETBOOK_VALUE
              ON FA_ASSET.ASSET_TAG_REDBOOK = FA_STG_ASSET_NETBOOK_VALUE.ASSET_TAG_NUMBER
            SET FA_ASSET.NETBOOK_VALUE = FA_STG_ASSET_NETBOOK_VALUE.NETBOOK_VALUE;

            -- Truncate staging table
            TRUNCATE TABLE FA_STG_ASSET_NETBOOK_VALUE;

            SET OUT_IS_EXECUTION_COMPLETE = 1;
        END IF;
    END IF;
END$$
DELIMITER ;