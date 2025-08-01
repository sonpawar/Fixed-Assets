
/*FA_REF_REQUESTOR_NOTIFIED*/

TRUNCATE TABLE `FA_REF_REQUESTOR_NOTIFIED`;

INSERT INTO `FA_REF_REQUESTOR_NOTIFIED` (`REQUESTOR_NOTIFIED_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'No – Not contacted', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Yes – items are unavailable', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Yes – items are available to collect', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);