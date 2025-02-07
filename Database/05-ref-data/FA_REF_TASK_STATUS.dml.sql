
/*FA_REF_TASK_STATUS*/

TRUNCATE TABLE `FA_REF_TASK_STATUS`;

INSERT INTO `FA_REF_TASK_STATUS` (`TASK_STATUS_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'New', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'In Progress', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Awaiting Enquiry', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Completed', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Cancelled', 5, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1);
