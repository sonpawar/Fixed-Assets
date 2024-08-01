
/*FA_REF_ENTITY_TYPE*/

TRUNCATE TABLE `FA_REF_ENTITY_TYPE`;

INSERT INTO `FA_REF_ENTITY_TYPE` (`ENTITY_TYPE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Asset', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Request', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Disposal Note', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'E-shipper', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Quote', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);