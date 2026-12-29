SELECT 
    gfs.alpha_code, gfs.DELIVERY_DATE
FROM
    gtr_folder_status gfs
WHERE
    gfs.alpha_code IN ('EBVW7XAK' , 'EKG3KPVK',
        'ERXRVGTV',
        'E20HAZBR',
        'EBWW3CY4',
        'EBVWH6DH')
ORDER BY gfs.alpha_code;

START TRANSACTION;

-- A. Restore 6 from backup
UPDATE gtr_folder_status SET DELIVERY_DATE = '2026-07-14 00:10' WHERE alpha_code = 'EBVW7XAK';
UPDATE gtr_folder_status SET DELIVERY_DATE = '2026-07-29 06:31' WHERE alpha_code = 'EKG3KPVK';
UPDATE gtr_folder_status SET DELIVERY_DATE = '2026-08-06 09:51' WHERE alpha_code = 'ERXRVGTV';
UPDATE gtr_folder_status SET DELIVERY_DATE = '2026-08-10 11:10' WHERE alpha_code = 'E20HAZBR';
UPDATE gtr_folder_status SET DELIVERY_DATE = '2026-08-17 14:44' WHERE alpha_code = 'EBWW3CY4';
UPDATE gtr_folder_status SET DELIVERY_DATE = '2026-07-23 09:55' WHERE alpha_code = 'EBVWH6DH';

SELECT 
    gfs.alpha_code, gfs.DELIVERY_DATE
FROM
    gtr_folder_status gfs
WHERE
    gfs.alpha_code IN ('EBVW7XAK' , 'EKG3KPVK',
        'ERXRVGTV',
        'E20HAZBR',
        'EBWW3CY4',
        'EBVWH6DH')
ORDER BY gfs.alpha_code;

COMMIT;
-- ROLLBACK;
