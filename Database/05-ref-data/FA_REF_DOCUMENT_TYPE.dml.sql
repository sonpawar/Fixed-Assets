
/*FA_REF_DOCUMENT_TYPE*/

TRUNCATE TABLE `FA_REF_DOCUMENT_TYPE`;

INSERT INTO `FA_REF_DOCUMENT_TYPE` (`DOCUMENT_TYPE_ID`, `NAME`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Images', 1, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(2, 'Maintenance', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Other', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Disposal Note Environmental Consideration Supporting Document', 4, 'trandal1', CURRENT_TIMESTAMP(), 'trandal1', CURRENT_TIMESTAMP(), 1),
(5, 'Pre Onboarding Document', 5, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(6, 'Custom Document', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Sale Agreement', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(8, 'Payment Receipt', 8, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(9, 'Signed Pre Onboarding Document', 9, 'spawar26', CURRENT_TIMESTAMP(), 'spawar26', CURRENT_TIMESTAMP(), 1),
(10, 'Proposal Document', 10, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);