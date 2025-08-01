
/*FA_REF_TASK_TYPE*/

TRUNCATE TABLE `FA_REF_TASK_TYPE`;

INSERT INTO `FA_REF_TASK_TYPE` (`TASK_TYPE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Request - Review Request', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Request - Edit Request', 2, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1),
(3, 'Raise E-shipper', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Acknowledge Received Asset', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Confirm Functional Location of Assets', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'Update Transport Information', 6, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1),
(7, 'Update Functional Location', 7, 'agupta67', CURRENT_TIMESTAMP(), 'agupta67', CURRENT_TIMESTAMP(), 0),
(8, 'Update Fixed Asset Register for Assets', 8, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(9, 'Update Transport Information for Returned Asset(s) in Request', 9, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1),
(10, 'Raise E-shipper for Returned Asset(s) in Request', 10, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1),
(11, 'Confirm Functional Location of Returned Assets in E-Shipper', 11, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1),
(12, 'Acknowledge Received Returned Asset(s) in E-Shipper', 12, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1),
(13, 'Manage Assets from Cancelled E-Shipper', 13, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(14, 'Update Transport Information for Cancelled Asset(s) in Eshipper Request', 14, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(15, 'Raise E-shipper for Cancelled Asset(s) in Eshipper Request', 15, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(16, 'Review Disposal Note', 16, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(17, 'Query for Disposal Note', 17, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(18, 'Select Approvers for Disposal Note', 18, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(19, 'Respond to the Buyer Message', 19, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(20, 'Add Estimated Asset Dispose of Date', 20, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(21, 'Add Actual Asset Dispose of Date', 21, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(22, 'Review Quotes', 22, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(23, 'Acknowledge Offer for Sale', 23, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(24, 'Upload Sales Agreement', 24, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(25, 'Add E-tracker Number', 25, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(26, 'Mark Invoice as Paid', 26, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(27, 'Update Transport Information for Remaining Asset(s)', 27, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(28, 'Raise E-shipper for Remaining Asset(s) in Eshipper', 28, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(29, 'Update SAP PM', 29, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(30, 'Select Approvers for Sale Value Acknowledgement', 30, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(31, 'Review Sale Offer Value', 31, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(32, 'Query for Sale Value', 32, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);
