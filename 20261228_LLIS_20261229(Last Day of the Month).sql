-- INVOICE INTERVAL: Last Day of the Month

-- CHECK: run before the updates, and again before COMMIT
SELECT
  e.alpha_code, e.folder_status, e.delivery_date, e.disposition,
  s.alpha_code, s.folder_status, s.disposition,
  c.alpha_code, c.folder_status, c.disposition
FROM gtr_folder_status e
LEFT JOIN gtr_folder_status s ON e.parent_alpha_code = s.alpha_code
LEFT JOIN gtr_folder_status c ON s.parent_alpha_code = c.alpha_code
WHERE e.alpha_code IN (
  'E2012EC9', 'E20N7K5Z', 'E20NTAKN', 'E23NZEND', 'E2N15E4Z', 'E2P127C6', 'E2PH438S', 'E2PH4BRA',
  'E2PH4EHA', 'E2R1BP2V', 'E2RN44YV', 'E2RNC08R', 'E2RNCH1S', 'E2S14Z0H', 'E2S1NN7N', 'E2SN2PP6',
  'EB88DNWE', 'EB980HS2', 'EB98WG00', 'EBA823BC', 'EBA82BT3', 'EBA84GB7', 'EBA86C8C', 'EBA88AP1',
  'EBA8HS61', 'EBA8NXV3', 'EBA8XDN7', 'EBVX09G9', 'EBVX89ZX', 'EBW87421', 'EBWW3049', 'EBWW6TB8',
  'EBWW8EZZ', 'EBWXHRC0', 'EBWXTGRR', 'EBXWYE5D', 'EK1344X0', 'EK237CPB', 'EK23H863', 'EKG33N6Y',
  'EKG38PY3', 'EKH2CE8W', 'EKH2XAS1', 'EKH37ZGY', 'EKH3Z6DY', 'EKP3G8R4', 'EKPRDX0H', 'EKPRV7Z8',
  'ER5SKDXR', 'ER5T6RZA', 'ER5TCTV3', 'ER5TE3HE', 'ER5TESH5', 'ER6SANDT', 'ER6SKRCE', 'ER6SXAZD',
  'ER93WP21', 'ER9R7VEG', 'ER9R94G1', 'ER9RG853', 'ER9RNEKX', 'ER9SBV84', 'ER9SD4K4', 'ERKRS9B7',
  'ERKS04E1', 'ERW3N3G7'
);

SELECT
gepa.price, gepa.create_invoice_tag,
  e.alpha_code, e.folder_status, e.delivery_date, e.disposition,
  s.alpha_code, s.folder_status, s.disposition,
  c.alpha_code, c.folder_status, c.disposition
FROM gtr_folder_status e
LEFT JOIN gtr_folder_status s ON e.parent_alpha_code = s.alpha_code
LEFT JOIN gtr_folder_status c ON s.parent_alpha_code = c.alpha_code
LEFT JOIN gtr_element_product_accounting gepa ON gepa.element_no = e.ALPHA_CODE
WHERE e.alpha_code IN (
  'E2P127C6', 'EB88DNWE', 'EBWW8EZZ', 'EBWXTGRR', 'EKH2CE8W', 'ERW3N3G7','ERKS04E1','ERW3N3G7','EB88DNWE','ER5SKDXR'
) aND price > 0;

SELECT id, element_no, price, create_invoice_tag
FROM gtr_element_product_accounting
WHERE element_no IN (
  'E2012EC9', 'E20N7K5Z', 'E20NTAKN', 'E23NZEND', 'E2N15E4Z', 'E2P127C6', 'E2PH438S', 'E2PH4BRA',
  'E2PH4EHA', 'E2R1BP2V', 'E2RN44YV', 'E2RNC08R', 'E2RNCH1S', 'E2S14Z0H', 'E2S1NN7N', 'E2SN2PP6',
  'EB88DNWE', 'EB980HS2', 'EB98WG00', 'EBA823BC', 'EBA82BT3', 'EBA84GB7', 'EBA86C8C', 'EBA88AP1',
  'EBA8HS61', 'EBA8NXV3', 'EBA8XDN7', 'EBVX09G9', 'EBVX89ZX', 'EBW87421', 'EBWW3049', 'EBWW6TB8',
  'EBWW8EZZ', 'EBWXHRC0', 'EBWXTGRR', 'EBXWYE5D', 'EK1344X0', 'EK237CPB', 'EK23H863', 'EKG33N6Y',
  'EKG38PY3', 'EKH2CE8W', 'EKH2XAS1', 'EKH37ZGY', 'EKH3Z6DY', 'EKP3G8R4', 'EKPRDX0H', 'EKPRV7Z8',
  'ER5SKDXR', 'ER5T6RZA', 'ER5TCTV3', 'ER5TE3HE', 'ER5TESH5', 'ER6SANDT', 'ER6SKRCE', 'ER6SXAZD',
  'ER93WP21', 'ER9R7VEG', 'ER9R94G1', 'ER9RG853', 'ER9RNEKX', 'ER9SBV84', 'ER9SD4K4', 'ERKRS9B7',
  'ERKS04E1', 'ERW3N3G7'
)
  AND price > 0;
  
  SELECT id, element_no, price, create_invoice_tag
FROM gtr_element_product_accounting
WHERE element_no IN (
  'E2P127C6', 'EB88DNWE', 'EBWW8EZZ', 'EBWXTGRR', 'EKH2CE8W', 'ERW3N3G7'
)
  AND price > 0;

SELECT *
FROM gtr_tax_history
WHERE GEPA_ID IN (
  SELECT id
  FROM gtr_element_product_accounting
  WHERE element_no IN (
    'E2P127C6', 'EB88DNWE', 'EBWW8EZZ', 'EBWXTGRR', 'EKH2CE8W', 'ERW3N3G7'
  )
    AND price > 0
);

START TRANSACTION;

-- 1. gtr_folder_status

-- Element to DEL (6 rows)
-- UPDATE gtr_folder_status
-- SET folder_status = 'DEL'
-- WHERE alpha_code IN (
--   'E2P127C6', 'EB88DNWE', 'EBWW8EZZ', 'EBWXTGRR', 'EKH2CE8W', 'ERW3N3G7'
-- );

-- Subject to DEL (36 rows)
-- UPDATE gtr_folder_status
-- SET folder_status = 'DEL'
-- WHERE alpha_code IN (
--   'S20NS2HG', 'S2RN7B85', 'SK23W1WS', 'SK23H9B3', 'SK23H25E', 'SBK9R93H', 'SBK9Y74N', 'SK23HSC3',
--   'S22N8ED7', 'S2RND73Y', 'S23NDW8W', 'S2S1S7Y8', 'S2S1ABVN', 'S2S1WVGH', 'S2S15R79', 'SBK94PWT',
--   'S2S1WR7Y', 'S2S18WWN', 'S2S1R9GX', 'S20HHRS3', 'S2P17XBA', 'SR5S6B6S', 'SR6SGT34', 'SRKRPW4Z',
--   'SR5SVZDG', 'SR6TBNKK', 'SR6T8SXK', 'SKPR3TSY', 'SBK83TK0', 'S2S1SBD1', 'SBK8D65Z', 'SBA8D52A',
--   'SK2R6ADK', 'SKPRV1SX', 'SKPRRPDX', 'SKE32RB9'
-- );

-- Case to DEL (37 rows)
-- UPDATE gtr_folder_status
-- SET folder_status = 'DEL'
-- WHERE alpha_code IN (
--   'CRBSAPCW', 'CK13EW9Y', 'CKP3KCN2', 'CR6SZ9YW', 'CR6SEHPS', 'CR6SWCNT', 'C2SNVG97', 'C2SN7XCD',
--   'CR6SGPS4', 'CK0343Z5', 'CKP31YEX', 'CKP31D5V', 'CBK90VH8', 'CBK90P8N', 'CBK9VHHX', 'CBK98449',
--   'C2RNR0X2', 'CBK9NY4Y', 'CBK971X9', 'CBK9ZP0X', 'CBVX62XD', 'CK12K0Y5', 'CK0R5059', 'CKPR31C9',
--   'CKH3RX96', 'CKPRT85B', 'CBA8X2P1', 'C2S14Y4Z', 'CR5TTYEH', 'C2S12H8D', 'CBK9WRD8', 'C2S1BWK5',
--   'C2R18WK8', 'CR5T9WS2', 'CR5TTYE0', 'CR5T9ZS9', 'CRVR7E1H'
-- );


-- Remove subject disposition (6 rows)
-- UPDATE gtr_folder_status
-- SET disposition = ""
-- WHERE alpha_code IN (
--   'S20NS2HG', 'S22N8ED7', 'S20HHRS3', 'S2P17XBA', 'SRKRPW4Z', 'SKE32RB9'
-- );

-- -- Remove case disposition (6 rows)
-- UPDATE gtr_folder_status
-- SET disposition = ""
-- WHERE alpha_code IN (
--   'CK13EW9Y', 'CK0343Z5', 'CBVX62XD', 'CK12K0Y5', 'CKH3RX96', 'CRVR7E1H'
-- );

-- Temporary delivery date (35 rows)
-- UPDATE gtr_folder_status
-- SET delivery_date = '2026-10-10 00:00'
-- WHERE alpha_code IN (
--   'E2012EC9', 'E20N7K5Z', 'E20NTAKN', 'E2N15E4Z', 'E2PH438S', 'E2PH4BRA', 'E2PH4EHA', 'EBVX09G9',
--   'EBVX89ZX', 'EBW87421', 'EBWW3049', 'EBWW6TB8', 'EBWXHRC0', 'EBXWYE5D', 'EK1344X0', 'EKG33N6Y',
--   'EKG38PY3', 'EKH2XAS1', 'EKH37ZGY', 'EKH3Z6DY', 'ER93WP21', 'ER9R7VEG', 'ER9R94G1', 'ER9RG853',
--   'ER9RNEKX', 'ER9SBV84', 'ER9SD4K4', 'ERKRS9B7', 'ERKS04E1', 'E2P127C6', 'EB88DNWE', 'EBWW8EZZ',
--   'EBWXTGRR', 'EKH2CE8W', 'ERW3N3G7'
-- );

-- 2. gtr_element_product_accounting

-- Tag to -1 (5 rows)
-- UPDATE gtr_element_product_accounting
-- SET create_invoice_tag = -1
-- WHERE id IN (
--   8755312, 8812496, 8711096, 8748120, 8734512
-- ) AND price > 0;

-- 3. gtr_tax_history

-- Remove tax info (6 rows)
DELETE FROM gtr_tax_history
WHERE GEPA_ID IN (
  8596948, 8711096, 8748120, 8755312, 8734512, 8812496
);

-- Run the CHECK again, then run only one:
-- COMMIT;
-- ROLLBACK;
