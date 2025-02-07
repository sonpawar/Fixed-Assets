
/*FA_REF_APPROVAL_STATUS*/

TRUNCATE TABLE `FA_REF_APPROVAL_STATUS`;

INSERT INTO `FA_REF_APPROVAL_STATUS` (`APPROVAL_STATUS_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Awaiting Completion of Actions', 1, 'srajawat', '2024-12-10 18:19:10', 'srajawat', '2024-12-10 18:19:10', 1),
(2, 'Awaiting More Information', 2, 'srajawat', '2024-12-10 18:19:10', 'srajawat', '2024-12-10 18:19:10', 1),
(3, 'Complete', 3, 'srajawat', '2024-12-10 18:19:10', 'srajawat', '2024-12-10 18:19:10', 1),
(4, 'Not Required', 4, 'srajawat', '2024-12-10 18:19:10', 'srajawat', '2024-12-10 18:19:10', 1);