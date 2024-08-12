
/*FA_REF_ACTIVITY_TYPE*/

TRUNCATE TABLE `FA_REF_ACTIVITY_TYPE`;

INSERT INTO `FA_REF_ACTIVITY_TYPE` (`ACTIVITY_TYPE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'User', 1, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(2, 'System', 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(3, 'Integration', 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(4, 'Error', 4, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1);