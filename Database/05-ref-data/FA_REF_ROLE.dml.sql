
/*FA_REF_ROLE*/

TRUNCATE TABLE `FA_REF_ROLE`;

INSERT INTO `FA_REF_ROLE` (`ROLE_ID`, `NAME`, `RANK`, `ROLE_GROUP`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'FA Asset Team Master', 0, 1, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(2, 'FA ME Asset Team Level C', 8, 2,  'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(3, 'FA ME Asset Team Level D', 7, 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(4, 'FA ME Asset Team Level LL6', 6, 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(5, 'FA ME Asset Team Level LL5', 5, 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(6, 'FA ME Asset Team Level LL4', 4, 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(7, 'FA ME Asset Team Level LL3', 3, 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(8, 'FA ME Asset Team Level LL2', 2, 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(9, 'FA ME Asset Team CEO', 1, 2, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(10, 'FA Finance Business Partner Level C', 8, 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(11, 'FA Finance Business Partner Level D', 7, 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(12, 'FA Finance Business Partner LL6', 6, 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(13, 'FA Finance Business Partner LL5', 5, 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(14, 'FA Finance Business Partner LL4', 4, 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(15, 'FA Finance Business Partner LL3', 3, 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(16, 'FA Finance Business Partner CFO', 2, 3, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(17, 'FA Fixed Asset Finance Team', 0, 4, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(18, 'FA Environmental Representative', 0, 5, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(19, 'FA Internal Buyer', 0, 6, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(20, 'FA External Buyer', 0, 7, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(21, 'FA Super User', 0, 8, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(22, 'FA Procurement Team', 0, 9, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(23, 'FA Legal Team', 0, 10, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1),
(24, 'FA Transactional Representative', 0, 11, 'srajawat', current_timestamp(), 'srajawat', current_timestamp(), 1);