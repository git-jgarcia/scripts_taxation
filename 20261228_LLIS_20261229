  SELECT element_no, price, create_invoice_tag
  FROM gtr_element_product_accounting
  WHERE element_no IN ('E2R1VBT8', 'EK23ESK2', 'EB984ZBW', 'EBK9T7VG', 'EK23ERTR', 'E2S10VXE', 'EK238KV3', 'ER6S3GTS', 'E2RN68DA', 'EK234V4Y', 'EKPR76CE')
    AND price > 0;
    
    SELECT g.ELEMENT_NO AS ALPHA_CODE, th.*
FROM gtr_tax_history th
JOIN gtr_element_product_accounting g ON g.ID = th.GEPA_ID
WHERE g.ELEMENT_NO IN ('EB88DNWE',
'E2P127C6',
'EBWXTGRR',
'EKH2CE8W',
'EBWW8EZZ')
ORDER BY g.ELEMENT_NO;

SELECT
*
FROM gtr_tax_history
WHERE GEPA_ID IN (
  SELECT id
  FROM gtr_element_product_accounting
  WHERE element_no IN ('E2R1VBT8', 'EK23ESK2', 'EB984ZBW', 'EBK9T7VG', 'EK23ERTR', 'E2S10VXE', 'EK238KV3', 'ER6S3GTS', 'E2RN68DA', 'EK234V4Y', 'EKPR76CE')
    AND price > 0
);

START Transaction;

-- DELETE FROM gtr_tax_history
-- WHERE TAX_HISTORY_ID IN (132259, 136278, 127792, 132258, 132345)
--   AND GEPA_ID IN (8755312, 8812496, 8711096, 8748120, 8734512);

commit;
