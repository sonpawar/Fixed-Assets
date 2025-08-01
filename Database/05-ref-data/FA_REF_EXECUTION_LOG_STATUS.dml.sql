
/*FA_REF_EXECUTION_LOG_STATUS*/

TRUNCATE TABLE `FA_REF_EXECUTION_LOG_STATUS`;

INSERT INTO `FA_REF_EXECUTION_LOG_STATUS` (`EXECUTION_LOG_STATUS_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Started', 1, 'sgantaya', '2025-07-21 08:51:51', 'sgantaya', '2025-07-21 08:51:51', 1),
(2, 'Loaded', 2, 'sgantaya', '2025-07-21 08:51:51', 'sgantaya', '2025-07-21 08:51:51', 1),
(3, 'Validated', 3, 'sgantaya', '2025-07-21 08:51:51', 'sgantaya', '2025-07-21 08:51:51', 1),
(4, 'Ingestion In Progress', 4, 'sgantaya', '2025-07-21 08:51:51', 'sgantaya', '2025-07-21 08:51:51', 1),
(5, 'Ingested', 5, 'sgantaya', '2025-07-21 08:51:51', 'sgantaya', '2025-07-21 08:51:51', 1),
(6, 'Exception', 6, 'sgantaya', '2025-07-21 08:51:51', 'sgantaya', '2025-07-21 08:51:51', 1),
(7, 'Timeout', 7, 'sgantaya', '2025-07-21 08:51:51', 'sgantaya', '2025-07-21 08:51:51', 1);