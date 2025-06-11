
/*FA_REF_DISPOSAL_NOTE_STATUS*/

TRUNCATE TABLE `FA_REF_DISPOSAL_NOTE_STATUS`;

INSERT INTO `FA_REF_DISPOSAL_NOTE_STATUS` (`DISPOSAL_NOTE_STATUS_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Draft', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Raised', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'In Query', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Approval In Progress', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Approved', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'Rejected', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Re-assign', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(8, 'Deleted', 8, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(9, 'Complete', 9, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(10, 'Edited', 10, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);