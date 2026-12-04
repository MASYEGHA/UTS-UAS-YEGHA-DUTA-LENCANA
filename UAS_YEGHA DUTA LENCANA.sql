SELECT column_name, data_type, data_length
FROM   user_tab_columns
WHERE  table_name = 'WF_COUNTRIES'
ORDER  BY column_id;

SELECT * FROM wf_world_regions ORDER BY region_id;

SELECT country_name, date_of_independence, national_holiday_date
FROM   wf_countries
FETCH FIRST 15 ROWS ONLY;



SELECT country_name, region_id
FROM   wf_countries;



SELECT department_id, department_name
FROM   departments
ORDER  BY department_id;



SELECT country_name, capitol, area
FROM   wf_countries
WHERE  region_id = 9
ORDER  BY country_name;



SELECT country_name
FROM   wf_countries
WHERE  country_name LIKE 'S%'
ORDER  BY country_name;



SELECT c.country_name,
       cu.currency_code,
       cu.currency_name
FROM   wf_countries c
JOIN   wf_currencies cu ON c.currency_code = cu.currency_code
WHERE  c.country_name LIKE 'S%'
ORDER  BY c.country_name;



SELECT country_name, highest_elevation
FROM   wf_countries
WHERE  highest_elevation BETWEEN 5000 AND 6000
ORDER  BY highest_elevation DESC;



SELECT DISTINCT region_id
FROM   wf_countries
ORDER  BY region_id;



SELECT c.region_id,
       r.region_name,
       c.country_name,
       c.capitol,
       c.date_of_independence
FROM   wf_countries c
JOIN   wf_world_regions r ON c.region_id = r.region_id
WHERE  c.date_of_independence BETWEEN 1944 AND 1946
ORDER  BY c.region_id, c.country_name;



SELECT COUNT(*) AS total_negara_merdeka_sebelum_indonesia
FROM   wf_countries
WHERE  date_of_independence < 1945;

SELECT country_name, date_of_independence
FROM   wf_countries
WHERE  date_of_independence < 1945
ORDER  BY date_of_independence, country_name;



SELECT COUNT(*) AS total_negara
FROM   wf_countries
WHERE  UPPER(national_holiday_date) LIKE '%JULY%'            -- <<< GANTI
AND    EXTRACT(YEAR FROM SYSDATE) - date_of_independence BETWEEN 30 AND 50;

SELECT country_name,
       national_holiday_date,
       date_of_independence,
       EXTRACT(YEAR FROM SYSDATE) - date_of_independence AS umur_negara
FROM   wf_countries
WHERE  UPPER(national_holiday_date) LIKE '%JULY%'            -- <<< GANTI
AND    EXTRACT(YEAR FROM SYSDATE) - date_of_independence BETWEEN 30 AND 50
ORDER  BY date_of_independence, country_name;



SELECT country_name, currency_code
FROM   wf_countries
WHERE  currency_code = 'EUR'
ORDER  BY country_name;



SELECT country_name, climate
FROM   wf_countries
WHERE  UPPER(climate) LIKE '%COLD%'
ORDER  BY country_name;



SELECT country_name, highest_elevation
FROM   wf_countries
ORDER  BY highest_elevation DESC NULLS LAST
FETCH FIRST 5 ROWS ONLY;



SELECT country_name, lowest_elevation
FROM   wf_countries
WHERE  lowest_elevation IS NOT NULL
ORDER  BY lowest_elevation ASC
FETCH FIRST 5 ROWS ONLY;



SELECT c.country_name,
       c.highest_elevation,
       ROUND((SELECT AVG(highest_elevation) FROM wf_countries), 2) AS rata_rata_dunia,
       ROUND(c.highest_elevation
             - (SELECT AVG(highest_elevation) FROM wf_countries), 2) AS selisih
FROM   wf_countries c
WHERE  c.country_name = 'Estonia';

-- 15b (alternatif memakai lowest_elevation)
SELECT c.country_name,
       c.lowest_elevation,
       ROUND((SELECT AVG(lowest_elevation) FROM wf_countries), 2) AS rata_rata_dunia,
       ROUND(c.lowest_elevation
             - (SELECT AVG(lowest_elevation) FROM wf_countries), 2) AS selisih
FROM   wf_countries c
WHERE  c.country_name = 'Estonia';



SELECT c.country_name, r.region_name
FROM   wf_countries c
JOIN   wf_world_regions r ON c.region_id = r.region_id
WHERE  UPPER(r.region_name) LIKE '%ASIA%'
ORDER  BY r.region_name, c.country_name;



SELECT c.country_name, r.region_name
FROM   wf_countries c
JOIN   wf_world_regions r ON c.region_id = r.region_id
WHERE  UPPER(r.region_name) LIKE '%EUROPE%'
ORDER  BY r.region_name, c.country_name;



SELECT SUM(CASE WHEN UPPER(r.region_name) LIKE '%ASIA%'   THEN 1 ELSE 0 END) AS total_asia,
       SUM(CASE WHEN UPPER(r.region_name) LIKE '%EUROPE%' THEN 1 ELSE 0 END) AS total_eropa,
       SUM(CASE WHEN UPPER(r.region_name) LIKE '%ASIA%'   THEN 1 ELSE 0 END)
     - SUM(CASE WHEN UPPER(r.region_name) LIKE '%EUROPE%' THEN 1 ELSE 0 END) AS selisih_asia_eropa
FROM   wf_countries c
JOIN   wf_world_regions r ON c.region_id = r.region_id;


