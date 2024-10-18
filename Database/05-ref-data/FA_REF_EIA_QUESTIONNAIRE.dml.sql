
/*FA_REF_EIA_QUESTIONNAIRE*/

TRUNCATE TABLE `FA_REF_EIA_QUESTIONNAIRE`;

INSERT INTO `FA_REF_EIA_QUESTIONNAIRE` (`EIA_QUESTIONNAIRE_ID`, `NAME`, `NOTE`, `SORT_ORDER`, `CREATED_BY`, `CREATED_ON`, `UPDATED_BY`, `UPDATED_ON`, `IS_ACTIVE`) VALUES
(1, 'Could the asset be classed as dangerous to transport?', 'Consider assets which may contain batteries or something which could be classed as an explosive', 1, 'srajawat', CURRENT_TIMESTAMP(), NULL, CURRENT_TIMESTAMP(), 1),
(2, 'Does the contain any potentially hazardous liquids?', 'Think about solvent containing liquids, oils, paint, industrial cleaning materials, chemical dosing agents.', 2, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(3, 'Is the asset made of any potentially hazardous materials?', 'Consider asbestos, toxic metals, etc.', 3, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(4, 'Are all potential power sources for the asset disconnected?', 'Consider remaining battery connections.', 4, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(5, 'Is the asset safe to move with other assets?', 'Try to avoid sending part loads wherever possible', 5, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(6, 'Is the asset going to be reused or disposed of?', 'If the asset is being disposed of it will need to be done compliantly with the correct paper work, waste transfer note, consignment note, 3040W, WR1, etc dependant on load.', 6, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1),
(7, 'Is the asset going to be cleaned before it is transported?', 'If cleaning activities are needed then it must be done in an area with suitable drainage.', 7, 'srajawat', CURRENT_TIMESTAMP(), 'srajawat', CURRENT_TIMESTAMP(), 1);
