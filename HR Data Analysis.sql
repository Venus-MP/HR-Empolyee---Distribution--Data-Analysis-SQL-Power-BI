CREATE DATABASE projects;

USE projects;

SELECT * FROM HR;


ALTER TABLE HR
CHANGE COLUMN ï»¿id emp_id VARCHAR(20) NULL;

DESCRIBE HR;

SELECT birthdate FROM HR;

SET sql_safe_updates = 0;

UPDATE HR
SET birthdate = CASE
  WHEN birthdate LIKE '%/%' THEN DATE_FORMAT(STR_TO_DATE(birthdate, '%m/%d/%Y'), '%Y-%m-%d')
  WHEN birthdate LIKE '%-%' THEN DATE_FORMAT(STR_TO_DATE(birthdate, '%m-%d-%y'), '%Y-%m-%d')
  ELSE NULL
END;

ALTER TABLE HR 
MODIFY COLUMN birthdate DATE;


UPDATE HR
SET hire_date = CASE
  WHEN hire_date LIKE '%/%' THEN DATE_FORMAT(STR_TO_DATE(hire_date, '%m/%d/%Y'), '%Y-%m-%d')
  WHEN hire_date LIKE '%-%' THEN DATE_FORMAT(STR_TO_DATE(hire_date, '%m-%d-%y'), '%Y-%m-%d')
  ELSE NULL
END;

UPDATE HR 
SET termdate = date(str_to_date(termdate,'%Y-%m-%d% H:%i:%s UTC'))
WHERE termdate is NOT NULL AND termdate != '' ;

UPDATE HR
SET termdate = IF(termdate IS NOT NULL AND termdate != '', date(str_to_date(termdate, '%Y-%m-%d %H:%i:%s UTC')), '0000-00-00')
WHERE true;

SELECT termdate FROM HR;

SET sql_mode = 'ALLOW_INVALID_DATES';


ALTER TABLE HR
MODIFY COLUMN termdate DATE;

ALTER TABLE HR
MODIFY COLUMN hire_date DATE;

ALTER TABLE HR ADD COLUMN age INT;

UPDATE HR
SET age = timestampdiff(YEAR,birthdate,CURDATE());

select 
MIN(age) AS youngest, MAX(age) AS oldest FROM HR;

SELECT COUNT(*) FROM HR WHERE age < 18;



select birthdate, age from HR;

SELECT * FROM HR;

describe HR;

SELECT hire_date from HR;

select birthdate from HR;











