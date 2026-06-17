create database medicals;
use medicals;

select * from patients;

-- 1. Show first name, last name, and gender of patients who's gender is 'M' 

select first_name,last_name , gender from patients where gender = "M";
-- 2. Show first name and last name of patients who does not have allergies. 


select first_name,last_name, allergies from patients where allergies = "No";
-- 3. Show first name of patients that start with the letter 'C' 

select first_name from patients where first_name like "c%";

-- 4. Show first name and last name of patients that weight within the range of 100  to 120 (inclusive) 

select first_name , last_name , weight from
patients where weight between 100 and 120;

-- 5. Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA' 
update patients
set allergies = 'NKA'
where allergies IS NULL;

-- 6. Show first name and last name concatenated into one column to show their full name. 

select first_name, last_name , 
concat(first_name, " ",last_name) as Full_Name from patients;

-- 7. Show first name, last name, and the full province name of each patient. 

select patients.first_name,patients.last_name, province_names.province_name from
Patients inner join province_names on 
province_names.province_id = Patients.province_id;

-- 8. Show how many patients have a birth_date with 2010 as the birth year. 

select first_name,last_name ,birth_date from patients where birth_date between 2010 and 2010;

-- 9. Show the first_name, last_name, and height of the patient with the greatest height. 

select first_name,last_name ,height from 
Patients order by height desc limit 1;

-- 10. Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000 

select *
from patients 
where patient_id in (1 ,45 ,534 , 879 ,1000);

-- 11. Show the total number of admissions 

select count(admission_date) as Total_Admissions from admissions;

-- 12. Show all the columns from admissions where the patient was admitted and  discharged on the same day. 

select * from admissions where admission_date = discharge_date ;

-- 13. Show the total number of admissions for patient_id 579. 

select count(patient_id) as Total_Admissions from admissions where patient_id = 579;

-- 14. Based on the cities that our patients live in, show unique cities that are in province_id 'NS'? 

select Province_id, city from patients where province_id = "NS";

-- 15. Write a query to find the first_name, last name and birth date of patients who have height more than 160 and weight more than 70 

select first_name, last_name ,birth_date from patients where height > 160 and Weight > 70;
-- 16. Show unique birth years from patients and order them by ascending. 

select distinct (year(birth_date)) as Unique_Years from patients order by (year(birth_date)) asc;


-- 17. Show unique first names from the patients table which only occurs once in the list. 
-- For example, if two or more people are named 'John' in the first_name column 
-- then don't include their name in the output list. If only 1 person is named 'Leo' 
-- then include them in the output. Tip: HAVING clause was added to SQL 
-- because the WHERE keyword cannot be used with aggregate functions. 

select distinct(First_Name) from patients
group by first_name
having count(first_name) = 1;

-- 18. Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long. 

select patient_id , first_name from patients 
where first_name like "s%s" 
having char_length(first_name) >= 6;

-- 19. Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.   Primary diagnosis is stored in the admissions table. 

select patients.patient_id , patients.first_name,patients.last_name , admissions.diagnosis
from patients
inner join admissions on 
admissions.patient_id = Patients.patient_id having diagnosis = "Dementia";



-- 20. Display every patient's first_name. Order the list by the length of each name  and then by alphbetically. 

select first_name from patients order by char_length(first_name) asc ,first_name;

-- 21. Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the separate row. 

select Gender,count(*) as Total_Patients from patients group by gender;

-- 22. Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row. 

select
sum(case when gender = "M" then 1 else  0 end )  as Male_Patients,
sum(case when gender = "F" then 1 else  0 end )  as Female_Patients
from patients;

-- 23. Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis. 

select patient_id , diagnosis 
from admissions
group by patient_id , diagnosis 
having count(diagnosis) >=2 ;

-- 24. Show the city and the total number of patients in the city. Order from most  to least patients and then by city name ascending. 

select city , count(patient_id) as Total_Patients 
from patients 
group by city 
order by citY asc;

-- 25. Show first name, last name and role of every person that is either patient or doctor. The roles are either "Patient" or "Doctor" 

select first_name,last_name ,"Patient" as role
from patients
union
select first_name,last_name ,"Doctor" as role
from doctors;

-- 26. Show all allergies ordered by popularity. Remove NULL values from query. 

select allergies , count(*) as Count_Of_Allergies 
from patients 
where allergies is not null
group by allergies
order by count_of_allergies desc;

-- 27. Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date. 

select first_name,last_name, birth_date 
from patients
where year(birth_date) 
between 1970 and 1979
order by birth_Date asc;


-- 28. We want to display each patient's full name in a single column. Their 
-- last_name in all upper letters must appear first, then first_name in all lower case 
-- letters. Separate the last_name and first_name with a comma. Order the list by 
-- the first_name in decending order    EX: SMITH,jane 

select 
concat(upper(last_name), " , ",lower(first_name)) as Full_Name
from patients
order by first_name desc;
-- 29. Show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000. 

select province_id ,sum(height) as Total_Sum_of_height 
from patients 
group by province_id 
having sum(height) >= 7000;

-- 30. Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni' 


select max(weight),min(weight),
max(weight) - min(weight) as weight_difference 
from patients 
where last_name = "Maroni";


-- 31. Show all of the days of the month (1-31) and how many admission_dates  occurred on that day. Sort by the day with most admissions to least admissions. 

select day(admission_date)  as Admisssion_Day, count(admission_date) as Total_Admissions 
from admissions 
group by admission_date 
order by count(admission_date) desc;

-- 32. Show all of the patients grouped into weight groups. Show the total amount 
-- of patients in each weight group. Order the list by the weight group decending. 
-- e.g. if they weight 100 to 109 they are placed in the 100 weight group, 110-119 = 
-- 110 weight group, etc. 

select 
    floor(weight / 10) * 10 as weight_group,   --   floor(weight / 10) removes the decimal and groups weights into ranges of 10 ,example: 127/10 = 12.7 → floor(12.7) = 12 → 12*10 = 120
    count(*) as total_patients
from patients
group by weight_group
order by weight_group desc;

-- Weight groups:
-- 0   = 0-9
-- 10  = 10-19
-- 20  = 20-29
-- ...
-- 100 = 100-109
-- 110 = 110-119
-- 120 = 120-129
-- 130 = 130-139
-- 140 = 140-149

select * ,weight from patients where weight> 149;

-- 33. Show patient_id, weight, height, isObese from the patients table. Display 
-- isObese as a boolean 0 or 1. Obese is defined as weight(kg)/(height(m). Weight is in units kg. Height is in units cm.



select Patient_id,weight,height,
case
when weight / ((height / 100.0) * (height / 100.0)) >= 30 then 1 else 0 end  as Is_Obese  -- 0 means No obese and 1 means obese  -- Here Height is in cm , so convertinginto m
from Patients;

-- BMI = Body Mass Index
-- Used to check if a person's weight is healthy for their height

-- BMI formula:
-- BMI = weight(kg) / height(m)^2

-- Height is stored in cm, so convert to meters:
-- height / 100.0
-- Example: 170 cm = 1.70 m

-- BMI obesity rule:
-- If BMI >= 30 → obese (1)
-- Else → not obese (0)




-- 34. Show patient_id, first_name, last_name, and attending doctor's specialty. 
-- Show only the patients who has a diagnosis as 'Epilepsy' and the doctor's first 
-- name is 'Lisa'. Check patients, admissions, and doctors tables for required 
-- information. 

select patients.patient_Id,patients.first_name,patients.last_name , doctors.specialty
from patients
join admissions on patients.patient_id = admissions.patient_id
join doctors on admissions.attending_doctor_id = doctors.doctor_id
where admissions .diagnosis = "Epilepsy" 
and
doctors.first_name = "Lisa";


-- SQL Schema: 
-- Note:- Change the column name attending_doctor_id to doctor_id of table admission 
-- to merge with table doctors

alter table admissions
rename column attending_doctor_id to doctor_id ;