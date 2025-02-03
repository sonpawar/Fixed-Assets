
/*FA_REF_SALE_TYPE*/

TRUNCATE TABLE `FA_REF_SALE_TYPE`;

INSERT INTO `FA_REF_SALE_TYPE` (`SALE_TYPE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Sale', 1, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(2, 'Auction', 2,  'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1);