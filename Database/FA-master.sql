-- FA Master SQL

SET FOREIGN_KEY_CHECKS = 0;

DROP FUNCTION IF EXISTS `IDEM_FN_DDL_UTIL_IS_FIELD_EXISTING`;

DELIMITER $$
CREATE FUNCTION `IDEM_FN_DDL_UTIL_IS_FIELD_EXISTING` (
  `in_tableName` VARCHAR(100),
  `in_fieldName` VARCHAR(100)
) RETURNS INT(11) RETURN (
    SELECT COUNT(COLUMN_NAME)
    FROM INFORMATION_SCHEMA.columns
    WHERE TABLE_SCHEMA = "FA"
    AND TABLE_NAME = in_tableName
    AND COLUMN_NAME = in_fieldName
)$$
DELIMITER ;

DROP FUNCTION IF EXISTS `IDEM_FN_DDL_UTIL_IS_CONSTRAINT_EXISTING`;

DELIMITER $$
CREATE FUNCTION `IDEM_FN_DDL_UTIL_IS_CONSTRAINT_EXISTING` (
  `in_tableName` VARCHAR(100),
  `in_constraintName` VARCHAR(100),
  `in_constraintType` VARCHAR(100) -- eg 'FOREIGN KEY'
) RETURNS INT(11) RETURN (
    SELECT COUNT(CONSTRAINT_NAME)
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = "FA"
    AND TABLE_NAME = in_tableName
    AND CONSTRAINT_NAME = in_constraintName
    AND CONSTRAINT_TYPE = in_constraintType

)$$
DELIMITER ;

DROP FUNCTION IF EXISTS `IDEM_FN_DDL_UTIL_IS_INDEX_EXISTING`;

DELIMITER $$
CREATE FUNCTION `IDEM_FN_DDL_UTIL_IS_INDEX_EXISTING` (
  `in_tableName` VARCHAR(100),
  `in_indexName` VARCHAR(100)
) RETURNS INT(11) RETURN (
    SELECT COUNT(INDEX_NAME)
    FROM INFORMATION_SCHEMA.STATISTICS
    WHERE TABLE_SCHEMA = "FA"
    AND TABLE_NAME = in_tableName
    AND INDEX_NAME = in_indexName

)$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_ADD_FIELD_IF_NOT_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_ADD_FIELD_IF_NOT_EXISTS` (IN `in_tableName` VARCHAR(100), IN `in_fieldName` VARCHAR(100), IN `in_fieldDefinition` VARCHAR(500), IN `in_afterFieldName` VARCHAR(100))  BEGIN

    SET @isFieldThere = IDEM_FN_DDL_UTIL_IS_FIELD_EXISTING(in_tableName, in_fieldName);

    IF (@isFieldThere = 0) THEN
        SET @ddl = CONCAT('ALTER TABLE ', in_tableName);
        SET @ddl = CONCAT(@ddl, ' ', 'ADD COLUMN');
        SET @ddl = CONCAT(@ddl, ' ', in_fieldName);
        SET @ddl = CONCAT(@ddl, ' ', in_fieldDefinition);
        SET @ddl = CONCAT(@ddl, ' ', 'AFTER');
        SET @ddl = CONCAT(@ddl, ' ', in_afterFieldName);

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        SET @msg = LEFT(CONCAT("SELECT 'Column ", in_fieldName, " on table ", in_tableName, " already exists - skipping add'"), 128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_DROP_FIELD_IF_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_DROP_FIELD_IF_EXISTS` (IN `in_tableName` VARCHAR(100), IN `in_fieldName` VARCHAR(100))  BEGIN

    SET @isFieldThere = IDEM_FN_DDL_UTIL_IS_FIELD_EXISTING(in_tableName, in_fieldName);

    IF (@isFieldThere = 1) THEN
        SET @ddl = CONCAT('ALTER TABLE ', in_tableName);
        SET @ddl = CONCAT(@ddl, ' ', 'DROP COLUMN');
        SET @ddl = CONCAT(@ddl, ' ', in_fieldName);

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        SET @msg = LEFT(CONCAT("SELECT 'Column ", in_fieldName, " on table ", in_tableName, " does not exist - skipping drop'"),128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_MODIFY_FIELD_IF_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_MODIFY_FIELD_IF_EXISTS` (
  IN `in_tableName` VARCHAR(100),
  IN `in_fieldName` VARCHAR(100),
  IN `in_fieldDefinition` VARCHAR(500),
  IN `in_afterFieldName` VARCHAR(100)
)  BEGIN

    SET @isFieldThere = IDEM_FN_DDL_UTIL_IS_FIELD_EXISTING(in_tableName, in_fieldName);
	SET @afterFieldName = IFNULL(in_afterFieldName, '');
	
	IF (@afterFieldName = '') THEN 
	    SET @msg = LEFT(CONCAT("Modify Column ", in_fieldName, " on table ", in_tableName, " - missing AFTER_COLUMN_NAME parameter - skipping modify'"),128);
            SIGNAL SQLSTATE '01000'
            SET MESSAGE_TEXT = @msg;
    END IF;

    IF (@isFieldThere = 1) THEN
        SET @ddl = CONCAT('ALTER TABLE ', in_tableName);
        SET @ddl = CONCAT(@ddl, ' ', 'MODIFY COLUMN');
        SET @ddl = CONCAT(@ddl, ' ', in_fieldName);
        SET @ddl = CONCAT(@ddl, ' ', in_fieldDefinition);
		IF @afterFieldName = 'FIRST' THEN
		    SET @ddl = CONCAT(@ddl, ' ', 'FIRST');
		ELSE
			SET @ddl = CONCAT(@ddl, ' ', 'AFTER');
			SET @ddl = CONCAT(@ddl, ' ', in_afterFieldName);
		END IF;

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        SET @msg = LEFT(CONCAT("SELECT 'Column ", in_fieldName, " on table ", in_tableName, " does not exist - skipping modify'"),128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_RENAME_FIELD_IF_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_RENAME_FIELD_IF_EXISTS` (
  IN `in_tableName` VARCHAR(100),
  IN `in_oldFieldName` VARCHAR(100),
  IN `in_newFieldName` VARCHAR(100),
  IN `in_newFieldDefinition` VARCHAR(500),
  IN `in_afterFieldName` VARCHAR(100)
)  BEGIN

    SET @isFieldThere = IDEM_FN_DDL_UTIL_IS_FIELD_EXISTING(in_tableName, in_oldFieldName);
	SET @afterFieldName = IFNULL(in_afterFieldName, '');
	
	IF (@afterFieldName = '') THEN 
	    SET @msg = LEFT(CONCAT("Rename Column ", in_fieldName, " on table ", in_tableName, " - missing AFTER_COLUMN_NAME parameter - skipping rename'"),128);
            SIGNAL SQLSTATE '01000'
            SET MESSAGE_TEXT = @msg;
    END IF;

    IF (@isFieldThere = 1) THEN
        SET @ddl = CONCAT('ALTER TABLE ', in_tableName);
        SET @ddl = CONCAT(@ddl, ' ', 'CHANGE') ;
        SET @ddl = CONCAT(@ddl, ' ', in_oldFieldName);
        SET @ddl = CONCAT(@ddl, ' ', in_newFieldName);
        SET @ddl = CONCAT(@ddl, ' ', in_newFieldDefinition);
        IF @afterFieldName = 'FIRST' THEN
		    SET @ddl = CONCAT(@ddl, ' ', 'FIRST');
		ELSE
			SET @ddl = CONCAT(@ddl, ' ', 'AFTER');
			SET @ddl = CONCAT(@ddl, ' ', in_afterFieldName);
		END IF;

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        SET @msg = LEFT(CONCAT("SELECT 'Column ", in_oldFieldName, " on table ", in_tableName, " does not exist - skipping rename'"),128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_ADD_CONSTRAINT_IF_NOT_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_ADD_CONSTRAINT_IF_NOT_EXISTS` (
  IN `in_tableName` VARCHAR(100),
  IN `in_constraintName` VARCHAR(100),
  IN `in_constraintType` VARCHAR(100),
  IN `in_constraintDefinition` VARCHAR(500)
)  BEGIN

    SET @isConstraintThere = IDEM_FN_DDL_UTIL_IS_CONSTRAINT_EXISTING(in_tableName, in_constraintName, in_constraintType);

    IF (@isConstraintThere = 0) THEN
        SET @ddl = CONCAT('ALTER TABLE ', in_tableName);
        SET @ddl = CONCAT(@ddl, ' ', 'ADD CONSTRAINT') ;
        SET @ddl = CONCAT(@ddl, ' ', in_constraintName);
        SET @ddl = CONCAT(@ddl, ' ', in_constraintDefinition);

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        SET @msg = LEFT(CONCAT("SELECT 'Constraint ", in_constraintName, " on table ", in_tableName, " exists - skipping add'"), 128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_DROP_CONSTRAINT_IF_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_DROP_CONSTRAINT_IF_EXISTS` (
  IN `in_tableName` VARCHAR(100),
  IN `in_constraintName` VARCHAR(100),
  IN `in_constraintType` VARCHAR(100)
)  BEGIN

    SET @isConstraintThere = IDEM_FN_DDL_UTIL_IS_CONSTRAINT_EXISTING(in_tableName, in_constraintName, in_constraintType);

    IF (@isConstraintThere = 1) THEN

        SET @overrideConstraintType = CASE
          WHEN in_constraintType = 'UNIQUE' THEN 'INDEX'
          ELSE in_constraintType
        END;

        SET @ddl = CONCAT('ALTER TABLE ', in_tableName);
        SET @ddl = CONCAT(@ddl, ' ', 'DROP');
        SET @ddl = CONCAT(@ddl, ' ', @overrideConstraintType); -- use overridden constraint type!
        SET @ddl = CONCAT(@ddl, ' ', in_constraintName);

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;

        -- If FK, also drop the index that the FK constraint created
        IF (in_constraintType = 'FOREIGN KEY') THEN
          CALL IDEM_SP_DDL_UTIL_DROP_INDEX_IF_EXISTS(in_tableName, in_constraintName);
        END IF;

    ELSE
        SET @msg = LEFT(CONCAT("SELECT '", in_constraintName, " on table ", in_tableName, " does not exist - skipping drop'"), 128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_ADD_INDEX_IF_NOT_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_ADD_INDEX_IF_NOT_EXISTS` (
  IN `in_tableName` VARCHAR(100),
  IN `in_indexName` VARCHAR(100),
  IN `in_indexColumns` VARCHAR(500)
)  BEGIN

    SET @isIndexThere = IDEM_FN_DDL_UTIL_IS_INDEX_EXISTING(in_tableName, in_indexName);

    IF (@isIndexThere = 0) THEN
        SET @ddl = CONCAT('CREATE INDEX ', in_indexName);
        SET @ddl = CONCAT(@ddl, ' ', 'ON') ;
        SET @ddl = CONCAT(@ddl, ' ', in_tableName);
        SET @ddl = CONCAT(@ddl, ' (', in_indexColumns, ')');

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        SET @msg = LEFT(CONCAT("SELECT 'Index ", in_indexName, " on table ", in_tableName, " exists - skipping add'"), 128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS `IDEM_SP_DDL_UTIL_DROP_INDEX_IF_EXISTS`;

DELIMITER $$
CREATE PROCEDURE `IDEM_SP_DDL_UTIL_DROP_INDEX_IF_EXISTS` (
  IN `in_tableName` VARCHAR(100),
  IN `in_indexName` VARCHAR(100)
)  BEGIN

    SET @isIndexThere = IDEM_FN_DDL_UTIL_IS_INDEX_EXISTING(in_tableName, in_indexName);

    IF (@isIndexThere = 1) THEN

        SET @ddl = CONCAT('DROP INDEX ', in_indexName);
        SET @ddl = CONCAT(@ddl, ' ', 'ON');
        SET @ddl = CONCAT(@ddl, ' ', in_tableName);

        PREPARE stmt FROM @ddl;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        SET @msg = LEFT(CONCAT("SELECT '", in_indexName, " on table ", in_tableName, " does not exist - skipping drop'"), 128);
        SIGNAL SQLSTATE '01000'
          SET MESSAGE_TEXT = @msg;
    END IF;

END$$
DELIMITER ;

/*FA_REF_AREA_OF_BUSINESS*/

CREATE TABLE IF NOT EXISTS `FA_REF_AREA_OF_BUSINESS` (
	`AREA_OF_BUSINESS_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`AREA_OF_BUSINESS_ID`)
);

/*FA_REF_BUILDING*/

CREATE TABLE IF NOT EXISTS `FA_REF_BUILDING` (
	`BUILDING_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`BUILDING_ID`)
);

/*FA_REF_ESTIMATED_COST_SOURCE*/

CREATE TABLE IF NOT EXISTS `FA_REF_ESTIMATED_COST_SOURCE` (
	`ESTIMATED_COST_SOURCE_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`ESTIMATED_COST_SOURCE_ID`)
);

/*FA_REF_GOVERNANCE_APPROVAL*/

CREATE TABLE IF NOT EXISTS `FA_REF_GOVERNANCE_APPROVAL` (
	`GOVERNANCE_APPROVAL_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`GOVERNANCE_APPROVAL_ID`)
);

/*FA_REF_MODEL_YEAR*/

CREATE TABLE IF NOT EXISTS `FA_REF_MODEL_YEAR` (
	`MODEL_YEAR_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`MODEL_YEAR_ID`)
);

/*FA_REF_PLATFORM_ARCHITECTURE*/

CREATE TABLE IF NOT EXISTS `FA_REF_PLATFORM_ARCHITECTURE` (
	`PLATFORM_ARCHITECTURE_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`PLATFORM_ARCHITECTURE_ID`)
);

/*FA_REF_PROJECT*/

CREATE TABLE IF NOT EXISTS `FA_REF_PROJECT` (
	`PROJECT_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`PROJECT_ID`)
);

/*FA_REF_RECOMMENDATION*/

CREATE TABLE IF NOT EXISTS `FA_REF_RECOMMENDATION` (
	`RECOMMENDATION_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`RECOMMENDATION_ID`)
);

/*FA_REF_REQUESTOR_NOTIFIED*/

CREATE TABLE IF NOT EXISTS `FA_REF_REQUESTOR_NOTIFIED` (
	`REQUESTOR_NOTIFIED_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`REQUESTOR_NOTIFIED_ID`)
);

/*FA_REF_SITE*/

CREATE TABLE IF NOT EXISTS `FA_REF_SITE` (
	`SITE_ID` INT(11) NOT NULL AUTO_INCREMENT,
	`NAME` VARCHAR(255) DEFAULT NULL,
	`SORT_ORDER` INT(11) DEFAULT NULL,
	`CREATED_BY` VARCHAR(50) DEFAULT NULL,
	`CREATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`UPDATED_BY` VARCHAR(50) DEFAULT NULL,
	`UPDATED_ON` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
	`IS_ACTIVE` TINYINT(1) NOT NULL DEFAULT 1,
	PRIMARY KEY (`SITE_ID`)
);
/* FK Constraints for FA application */



/*FA_REF_AREA_OF_BUSINESS*/

TRUNCATE TABLE `FA_REF_AREA_OF_BUSINESS`;

INSERT INTO `FA_REF_AREA_OF_BUSINESS` (`AREA_OF_BUSINESS_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Body in White', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Dimensional', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Paint', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'PTME', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Trim', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'Stampings', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Other', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_BUILDING*/

TRUNCATE TABLE `FA_REF_BUILDING`;

INSERT INTO `FA_REF_BUILDING` (`BUILDING_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Press Shop', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'BS1', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'BS2', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'BS3', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'BS4 (JEA)', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'Body Shop', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Paint Shop', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(8, 'FA1', 8, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(9, 'FA2', 9, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(10, 'FA3', 10, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(11, 'Trim & Final', 11, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(12, 'Mod 1', 12, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(13, 'Mod 2', 13, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(14, 'Mod 3', 14, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(15, 'Mod 4', 15, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(16, 'Mod 5', 16, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(17, 'Mod 6', 17, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(18, 'Other', 18, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_ESTIMATED_COST_SOURCE*/

TRUNCATE TABLE `FA_REF_ESTIMATED_COST_SOURCE`;

INSERT INTO `FA_REF_ESTIMATED_COST_SOURCE` (`ESTIMATED_COST_SOURCE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Engineer estimate', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Equipment supplier quote', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'PAN17', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'PAN18', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'PAN19', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'PAN20', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Other', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_GOVERNANCE_APPROVAL*/

TRUNCATE TABLE `FA_REF_GOVERNANCE_APPROVAL`;

INSERT INTO `FA_REF_GOVERNANCE_APPROVAL` (`GOVERNANCE_APPROVAL_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Approve', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Reject', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Defer', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_MODEL_YEAR*/

TRUNCATE TABLE `FA_REF_MODEL_YEAR`;

INSERT INTO `FA_REF_MODEL_YEAR` (`MODEL_YEAR_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, '25MY', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, '26MY', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, '27MY', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, '28MY', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, '29MY', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, '30MY', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Maintenance', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(8, 'NA', 8, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_PLATFORM_ARCHITECTURE*/

TRUNCATE TABLE `FA_REF_PLATFORM_ARCHITECTURE`;

INSERT INTO `FA_REF_PLATFORM_ARCHITECTURE` (`PLATFORM_ARCHITECTURE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'MLA-H', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'EMA', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'JEA', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'PTA', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'D7u', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'D7a', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_PROJECT*/

TRUNCATE TABLE `FA_REF_PROJECT`;

INSERT INTO `FA_REF_PROJECT` (`PROJECT_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Other BS1 Uplift', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'FA3 Uplift', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'MLA BEV', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Nitra L462/L663', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'PTA L551/L550', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'L460', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'L461', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(8, 'L462', 8, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(9, 'L384', 9, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(10, 'L481', 10, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(11, 'L550', 11, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(12, 'L551', 12, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(13, 'L560', 13, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(14, 'L663', 14, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(15, 'X260', 15, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(16, 'X500', 16, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(17, 'X760', 17, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(18, 'X761', 18, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(19, 'X900', 19, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(20, 'X901', 20, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_RECOMMENDATION*/

TRUNCATE TABLE `FA_REF_RECOMMENDATION`;

INSERT INTO `FA_REF_RECOMMENDATION` (`RECOMMENDATION_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Buy New', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Reuse', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Refurb then Reuse', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Loan', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Other', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_REQUESTOR_NOTIFIED*/

TRUNCATE TABLE `FA_REF_REQUESTOR_NOTIFIED`;

INSERT INTO `FA_REF_REQUESTOR_NOTIFIED` (`REQUESTOR_NOTIFIED_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'No – Not contacted', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Yes – items are unavailable', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Yes – items are available to collect', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);

/*FA_REF_SITE*/

TRUNCATE TABLE `FA_REF_SITE`;

INSERT INTO `FA_REF_SITE` (`SITE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Browns Lane', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'CJLR', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Castle Bromwich', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Wolverhampton EPMC', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Fen End', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'Gaydon', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Graz', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(8, 'Halewood', 8, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(9, 'Hams Hall BAC', 9, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(10, 'Oxford Road DC1 Classic Works', 10, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(11, 'Oxford Road DC3 Special Vehicle Operations', 11, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(12, 'JWF', 12, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(13, 'Nitra', 13, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(14, 'CB Pilot Operations', 14, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(15, 'Pune', 15, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(16, 'Solihul', 16, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(17, 'University of Warwick', 17, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(18, 'Wellesbourne', 18, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(19, 'Whitley', 19, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(20, 'Lyons Park Pilot Operations', 20, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(21, 'Oxford Road DC7 Pilot Operations', 21, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(22, 'Solihul LOC', 22, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);
SET FOREIGN_KEY_CHECKS = 1;
-- FA Master SQL Build Complete

