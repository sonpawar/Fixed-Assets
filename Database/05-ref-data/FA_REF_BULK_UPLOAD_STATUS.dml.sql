
/*FA_REF_BULK_UPLOAD_STATUS*/

TRUNCATE TABLE `FA_REF_BULK_UPLOAD_STATUS`;

INSERT INTO `FA_REF_BULK_UPLOAD_STATUS` (`BULK_UPLOAD_STATUS_ID`, `NAME`, `STEPS`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Awaiting SAP PM Review', 'Initiated, Awaiting SAP PM Review', 3, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1),
(2, 'Awaiting Fixed Asset Finance Review', 'Awaiting Fixed Asset Finance Review', 1, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1),
(3, 'Awaiting ME Review', 'Awaiting ME Review', 2, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1),
(4, 'Completed', 'Completed', 4, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1);