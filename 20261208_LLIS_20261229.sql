-- =====================================================================
-- Restore DELIVERY_DATE for 24 elements
--   A. 23 elements -> original date from sandbox_db.gtr_folder_status_20261210
--   B. E2P13B5B    -> '' (was blank; not in backup)
-- Run all, check VERIFY, then COMMIT; or ROLLBACK;
-- =====================================================================
SELECT 
alpha_code, delivery_date, folder_status, parent_alpha_code
FROM gtr_folder_status e
WHERE alpha_code = 'E2P13B5B';

SELECT 
alpha_code, delivery_date, folder_status, parent_alpha_code
FROM gtr_folder_status e
WHERE alpha_code = 'SK1227R0';

SELECT 
alpha_code, delivery_date, folder_status, parent_alpha_code
FROM gtr_folder_status e
WHERE alpha_code = 'CRKRPADD';

-- UPDATE gtr_folder_status SET folder_status = 'CAN' WHERE alpha_code IN ('SK1227R0','CRKRPADD','E2P13B5B');

SELECT 
    gfs.alpha_code,
    gfs.DELIVERY_DATE current_delivery_date,
    CASE
        WHEN gfs.alpha_code = 'E2P13B5B' THEN ''
        ELSE bak.DELIVERY_DATE
    END restore_to
FROM
    gtr_folder_status gfs
        LEFT JOIN
    sandbox_db.gtr_folder_status_20261210 bak ON bak.alpha_code = gfs.alpha_code
WHERE
    gfs.alpha_code IN ('E2P13B5B' , 'E20H7DX6',
        'EBWWRE44',
        'EBVWE1NX',
        'EBVXY3H4',
        'EBVXSVNS',
        'EKH23X7P',
        'E20H1CNT',
        'E20HK0DW',
        'ERKRZK4E',
        'E2PH3V1G',
        'E201T5ES',
        'EKH3SRG7',
        'E2PH4231',
        'ER9REWRE',
        'E201EKEW',
        'EBXWKVTE',
        'EBXW1YK4',
        'EK12B5A1',
        'EK126GDB',
        'EKH3BV9Y',
        'EK12TZZN',
        'E2PHTX9R',
        'ER9S6B0Y')
ORDER BY gfs.alpha_code;




START TRANSACTION;


-- A. Restore 23 from backup
-- UPDATE gtr_folder_status gfs
--         JOIN
--     sandbox_db.gtr_folder_status_20261210 bak ON bak.alpha_code = gfs.alpha_code 
-- SET 
--     gfs.DELIVERY_DATE = bak.DELIVERY_DATE
-- WHERE
--     gfs.alpha_code IN ('E20H7DX6' , 'EBWWRE44',
--         'EBVWE1NX',
--         'EBVXY3H4',
--         'EBVXSVNS',
--         'EKH23X7P',
--         'E20H1CNT',
--         'E20HK0DW',
--         'ERKRZK4E',
--         'E2PH3V1G',
--         'E201T5ES',
--         'EKH3SRG7',
--         'E2PH4231',
--         'ER9REWRE',
--         'E201EKEW',
--         'EBXWKVTE',
--         'EBXW1YK4',
--         'EK12B5A1',
--         'EK126GDB',
--         'EKH3BV9Y',
--         'EK12TZZN',
--         'E2PHTX9R',
--         'ER9S6B0Y')
--         AND NOT (gfs.DELIVERY_DATE <=> bak.DELIVERY_DATE);-- expect 23 rows


-- UPDATE gtr_folder_status 
-- SET 
--     DELIVERY_DATE = ''
-- WHERE
--     alpha_code = 'E2P13B5B';-- expect 1 row




SELECT 
    gfs.alpha_code,
    gfs.DELIVERY_DATE,
    CASE
        WHEN
            gfs.alpha_code = 'E2P13B5B'
        THEN
            IF(gfs.DELIVERY_DATE = '',
                'OK',
                'CHECK')
        WHEN gfs.DELIVERY_DATE <=> bak.DELIVERY_DATE THEN 'OK'
        ELSE 'CHECK'
    END result
FROM
    gtr_folder_status gfs
        LEFT JOIN
    sandbox_db.gtr_folder_status_20261210 bak ON bak.alpha_code = gfs.alpha_code
WHERE
    gfs.alpha_code IN ('E2P13B5B' , 'E20H7DX6',
        'EBWWRE44',
        'EBVWE1NX',
        'EBVXY3H4',
        'EBVXSVNS',
        'EKH23X7P',
        'E20H1CNT',
        'E20HK0DW',
        'ERKRZK4E',
        'E2PH3V1G',
        'E201T5ES',
        'EKH3SRG7',
        'E2PH4231',
        'ER9REWRE',
        'E201EKEW',
        'EBXWKVTE',
        'EBXW1YK4',
        'EK12B5A1',
        'EK126GDB',
        'EKH3BV9Y',
        'EK12TZZN',
        'E2PHTX9R',
        'ER9S6B0Y')
ORDER BY gfs.alpha_code;


-- COMMIT;
-- ROLLBACK;
