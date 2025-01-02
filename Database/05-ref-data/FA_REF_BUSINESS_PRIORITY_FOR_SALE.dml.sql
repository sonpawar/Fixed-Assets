
/*FA_REF_BUSINESS_PRIORITY_FOR_SALE*/

TRUNCATE TABLE `FA_REF_BUSINESS_PRIORITY_FOR_SALE`;

INSERT INTO `FA_REF_BUSINESS_PRIORITY_FOR_SALE`(`BUSINESS_PRIORITY_FOR_SALE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES 
(1, 'Removed by a deadline', 1, 'bnaroju', current_timestamp(), 'bnaroju', current_timestamp(), 1),
(2, 'To maximise profit', 2, 'bnaroju', current_timestamp(), 'bnaroju', current_timestamp(), 1),
(3, 'Decommissioning', 3, 'bnaroju', current_timestamp(), 'bnaroju', current_timestamp(), 1),
(4, 'Other', 4, 'bnaroju', current_timestamp(), 'bnaroju', current_timestamp(), 1);