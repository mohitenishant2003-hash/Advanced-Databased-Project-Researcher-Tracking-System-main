use research_lab_db;

-- CRUD-- 
insert into Researchers(first_name , last_name , email , phone,specialization , join_date)
values
('Lina' , 'Yusuf' , 'lina.yusuf@lab.com' , '2333255565' , 'Microbiology' , '2025-01-01');

Select * from Researchers
where specialization = 'Biochemistry';

update Equipment
set equipment_status = 'Under Maintaince'
where equipment_id = 1;

delete from Bookings
where booking_status = 'Cancelled';

-- Filtering-- 
select * from Projects
where project_status = 'Active';

select * from Equipment 
where category = 'Imaging';

select * from Experiments
where experiment_date between '2026-03-01' and '2026-03-31';

select * from Researchers
order by join_date desc;

-- Aggregation--
select count(*) as total_researchers
from Researchers;

select project_status , count(*) as total_projects
from Projects
group by project_status;

select avg(summary_score) as avg_experiment_score
from Experiment_results;

select category , count(*) as equipment_count
from Equipment
group by category;