
/*FA_REF_BULK_UPLOAD_STATUS*/

TRUNCATE TABLE `FA_REF_BULK_UPLOAD_STATUS`;

INSERT INTO `FA_REF_BULK_UPLOAD_STATUS` (`BULK_UPLOAD_STATUS_ID`, `NAME`, `STEPS`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Pending SAP PM Review', 'Initiated, Submitted by ME Asset, Pending SAP PM Review', 4, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1),
(2, 'Pending Fixed Asset Finance Review', 'Submitted by SAP PM, Pending Fixed Asset Finance Review', 2, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1),
(3, 'Pending ME Review', 'Submitted by Fixed Asset Finance, Pending ME Asset Review', 3, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1),
(4, 'Moved to Master List', '', 1, 'hkumar21', CURRENT_TIMESTAMP(), 'hkumar21', CURRENT_TIMESTAMP(), 1);