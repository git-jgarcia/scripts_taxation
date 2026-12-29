-- INVOICE INTERVAL: Every Friday

-- CHECK: run before the updates, and again before COMMIT
SELECT
  e.alpha_code, e.folder_status, e.delivery_date, e.disposition,
  s.alpha_code, s.folder_status, s.disposition,
  c.alpha_code, c.folder_status, c.disposition
FROM gtr_folder_status e
LEFT JOIN gtr_folder_status s ON e.parent_alpha_code = s.alpha_code
LEFT JOIN gtr_folder_status c ON s.parent_alpha_code = c.alpha_code
WHERE e.alpha_code IN (
  'E2R1VBT8', 'E2RN68DA', 'E2RNNK5W', 'E2RNP0A9', 'E2RNZG4P', 'E2S10VXE', 'E2S1E2YW', 'E2S1K8PD',
  'EB984ZBW', 'EB9XN1DN', 'EBA8WZS2', 'EBK9S309', 'EBK9T7VG', 'EK234V4Y', 'EK238KV3', 'EK23ERTR',
  'EK23ESK2', 'EK23WXDS', 'EKPR76CE', 'EKPRA6GG', 'ER6S3GTS', 'ER6SAR21', 'ER6SBC5V', 'ER6SYVTZ'
);

SELECT id, element_no, price, create_invoice_tag
FROM gtr_element_product_accounting
WHERE element_no IN (
  'E2R1VBT8', 'EB9XN1DN', 'EK23ESK2', 'EB984ZBW', 'EBK9T7VG', 'EK23ERTR', 'E2S10VXE', 'EK238KV3', 'ER6S3GTS', 'E2RN68DA', 'EK234V4Y', 'EKPR76CE', 'EKPRA6GG', 'E2S1K8PD', 'E2RNZG4P', 'EBA8WZS2', 'EBK9S309', 'ER6SYVTZ', 'EK23WXDS', 'ER6SBC5V', 'E2S1E2YW', 'E2RNNK5W'
) AND price > 0;

SELECT *
FROM gtr_tax_history
WHERE GEPA_ID IN (
  SELECT id
  FROM gtr_element_product_accounting
  WHERE element_no IN (
    'E2R1VBT8', 'E2RN68DA', 'E2RNNK5W', 'E2RNZG4P', 'E2S10VXE', 'E2S1E2YW', 'E2S1K8PD', 'EB984ZBW',
    'EB9XN1DN', 'EBA8WZS2', 'EBK9S309', 'EBK9T7VG', 'EK234V4Y', 'EK238KV3', 'EK23ERTR', 'EK23ESK2',
    'EK23WXDS', 'EKPR76CE', 'EKPRA6GG', 'ER6S3GTS', 'ER6SBC5V', 'ER6SYVTZ'
  ) AND price > 0 AND create_invoice_tag = 0
);


START TRANSACTION;

-- 1. gtr_folder_status

-- Subject to DEL (22 rows)
-- UPDATE gtr_folder_status
-- SET folder_status = 'DEL'
-- WHERE alpha_code IN (
--   'SKP3N5T9', 'SK23BCPT', 'SK23032H', 'SKP31X83', 'SB983AAX', 'SBK9311G', 'SBK9ZHSD', 'S2RNRVG6',
--   'S2S1Z76N', 'S2RN63PV', 'S2RNP37S', 'SR6SKYWG', 'SK2R40BK', 'SR6S504Z', 'SKPRNEE8', 'SR6SNRTZ',
--   'SR5TW2RY', 'SR5TKK9B', 'SKPRTHGN', 'SK2RKN76', 'SKPRHA5P', 'SKPRH4TP'
-- );

-- Case to DEL (22 rows)
-- UPDATE gtr_folder_status
-- SET folder_status = 'DEL'
-- WHERE alpha_code IN (
--   'CR6S23EB', 'CR6SX35X', 'CR7SZ0AK', 'CKPRPYCK', 'C2RN1S80', 'C2RNC8WR', 'C2RNBD66', 'CK23DEPB',
--   'CBK9TSDN', 'CK233V5T', 'CK23WBY3', 'CR5TDX5S', 'CR6T6BPB', 'CK2RBZWK', 'CR5T16V0', 'CKPR2CTP',
--   'CBK8V5YH', 'CBK8VB0P', 'CR5TXA9P', 'CR6TNARC', 'CR5T0PP3', 'CR6TKX76'
-- );

-- Subject to CAN (2 rows)
-- UPDATE gtr_folder_status
-- SET folder_status = 'CAN'
-- WHERE alpha_code IN (
--   'SB98C3X8', 'S2R1YC7D'
-- );

-- Case to CAN (2 rows)
-- UPDATE gtr_folder_status
-- SET folder_status = 'CAN'
-- WHERE alpha_code IN (
--   'C23NP28T', 'CB987WED'
-- );


-- Remove subject disposition (2 rows)
-- UPDATE gtr_folder_status
-- SET disposition = ""
-- WHERE alpha_code IN (
--   'SB98C3X8', 'S2R1YC7D'
-- );

-- Remove case disposition (2 rows)
-- UPDATE gtr_folder_status
-- SET disposition = ""
-- WHERE alpha_code IN (
--   'C23NP28T', 'CB987WED'
-- );

-- 2. gtr_element_product_accounting

-- Tag to -1 (22 rows)
-- UPDATE gtr_element_product_accounting
-- SET create_invoice_tag = -1
-- WHERE id IN (
--   8865392, 8880124, 8902216, 8888988, 8888424, 8895180, 8886152, 8886400,
--   8847580, 8900188, 8900884, 8895580, 8901516, 8897388, 8898828, 8893716,
--   8899776, 8880980, 8889828, 8895528, 8898788, 8899784
-- ) AND price > 0 AND create_invoice_tag = 0;

-- Price to 0 (2 rows)
-- UPDATE gtr_element_product_accounting
-- SET price = 0
-- WHERE id IN (
--   8865392, 8847580
-- );

-- 3. gtr_tax_history

-- Remove tax info (11 rows)
-- DELETE FROM gtr_tax_history
-- WHERE GEPA_ID IN (
--   8895580, 8895528, 8886400, 8888424, 8897388, 8880124, 8898828, 8893716,
--   8865392, 8880980, 8901516
-- );

-- Run the CHECK again, then run only one:
-- COMMIT;
-- ROLLBACK;
