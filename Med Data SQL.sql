select first_name, last_name from patients
where gender="M";

select first_name, last_name from patients
where allergies is null;

select first_name from patients
where first_name like "C%";

select first_name, last_name,weight from patients
where weight between 100 and 120;

update patients
set allergies = "NKA" where allergies is NULL;

select concat_ws(' ',first_name,last_name) as full_name from patients;

select p.first_name, p.last_name, p_n.province_name from patients p
inner join province_names p_n
on p.province_id = p_n.province_id;

select count(birth_date) from patients
where birth_date like '%2010%'; 

select first_name, last_name, height from patients
where height = (select max(height) from patients group by height order by height desc limit 1);

select * from patients
where patient_id in (1, 45, 534, 879, 1000);

select count(admission_date) from admissions;

select * from admissions
where admission_date = discharge_date;

select count(patient_id) from admissions
where patient_id= 579;

select distinct(city) from patients
where province_id ='NS';

select first_name, last_name, birth_date from patients
where height > 160 and weight >70;

select distinct(year(birth_date)) from patients
order by year(birth_date) asc;

select distinct(first_name) from patients;