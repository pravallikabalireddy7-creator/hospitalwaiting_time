use hospitalwaiting_time;
create table doctors(
doctor_id int primary key,
doctor_name varchar(50),
department varchar(50),
available_hours int
);
insert into doctors values
(101, 'DR. A', 'cardiology', 8),
(102, 'DR. B', 'neurology', 6),
(103, 'DR. C', 'orthopedics', 7);

create table patients (
patient_id int primary key,
department_id varchar(50),
doctor_id int,
visit_date date,
visit_time time,
waiting_time int,
paitent_type varchar(50)
);
insert into patients values
(1,'cardiology',101,'2026-04-01','10:30:00',45,'Normal'),
(2,'neurology',102,'2026-04-02','11:30:00',55,'Normal'),
(3,'orthopedics',103,'2026-04-03','12:30:00',35,'Emergency'),
(4,'neurology',104,'2026-04-04','1:30:00',25,'Normal'),
(5,'cardiology',105,'2026-04-05','2:30:00',15,'Emergency'),
(6,'cardiology',106,'2026-04-06','3:30:00',25,'Normal');


select department_id, avg(waiting_time) as avg_waiting_time
from patients
group by department_id;

select visit_date , count(*) as  total_patients
from patients
group by visit_date;

select d.doctor_id ,count(p.patient_id) as patient_handled,d.available_hours
from patients p
join doctors d
on d.doctor_id = p.doctor_id
group by d.doctor_id,d.available_hours;

select paitent_type ,avg(waiting_time)
from patients
group by paitent_type;


