-- SET SQL_SAFE_UPDATES = 0;
USE md_water_services;

-- DESCRIBE TABLES;

SELECT * FROM well_pollution LIMIT 5;

DESCRIBE water_source;

SELECT * FROM water_source;

SELECT DISTINCT type_of_water_source FROM water_source;

SELECT * FROM visits LIMIT 10;

SELECT * FROM visits WHERE time_in_queue > 500;

SELECT * FROM visits;

SELECT * FROM water_source WHERE source_id IN ("AkKi00881224","AkLu01628224","AkRu05234224","HaRu19601224");

SELECT * FROM water_quality LIMIT 5;

SELECT * FROM water_quality WHERE subjective_quality_score = 10 AND visit_count =2;

SELECT * FROM well_pollution LIMIT 5;

SELECT * FROM well_pollution WHERE results = "clean" AND biological > 0.01;

SELECT  *
FROM 
well_pollution 
WHERE 
results = "clean"
AND
biological > 0.01
ANd
description LIKE "clean%";

CREATE TABLE
md_water_services.well_pollution_copy 
AS (
SELECT
*
FROM
md_water_services.well_pollution
);

SELECT * FROM well_pollution_copy LIMIT 5;

UPDATE well_pollution_copy
SET
description = 'Bacteria: E. coli'
 WHERE
 description = 'Clean Bacteria: E. coli';
 
 UPDATE
well_pollution_copy
SET
description = 'Bacteria: Giardia Lamblia'
WHERE
description = 'Clean Bacteria: Giardia Lamblia';

UPDATE well_pollution_copy
SET
results = 'contaminated: Biological'
WHERE 
biological > 0.01 AND results = 'clean';

SELECT
*
FROM
well_pollution_copy
WHERE
description LIKE "Clean_%"
OR (results = "Clean" AND biological > 0.01);
DROP TABLE
md_water_services.well_pollution_copy;
SELECT * FROM employee LIMIT 5;
SELECT address FROM employee WHERE employee_name = 'Bello Azibo';
SELECT employee_name,phone_number FROM employee WHERE position = "Micro Biologist";
SELECT * FROM water_source ORDER BY number_of_people_served DESC;
SELECT * FROM global_water_access LIMIT 5;
SELECT pop_n FROM global_water_access WHERE name = 'Maji Ndogo';
SELECT employee_name FROM employee WHERE province_name= 'Hawassa' AND (position = 'Fielf Surveyor' OR address LIKE '%Avenue');
SELECT employee_name FROM employee WHERE (employee_name LIKE '%A%' OR employee_name LIKE '%M%') AND (phone_number LIKE '%86%' OR phone_number LIKE '%11%') AND position = 'Field Surveyor';
SELECT COUNT (employee_name) FROM employee;