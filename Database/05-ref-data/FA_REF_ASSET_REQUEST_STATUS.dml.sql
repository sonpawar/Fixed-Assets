
/*FA_REF_ASSET_REQUEST_STATUS*/

TRUNCATE TABLE `FA_REF_ASSET_REQUEST_STATUS`;

INSERT INTO `FA_REF_ASSET_REQUEST_STATUS` (`ASSET_REQUEST_STATUS_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Reserved', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Not Reserved', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Awaiting Collection', 3, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(4, 'Awaiting Decommissioning', 4, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(5, 'Awaiting Transport Collection', 5, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(6, 'Awaiting Raising Eshipper', 6, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1);