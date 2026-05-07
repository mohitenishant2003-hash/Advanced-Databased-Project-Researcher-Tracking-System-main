use research_lab_db;

-- Experiments with project and lead researchers-- 
select 
	e.experiment_id,
    e.experiment_title,
    p.project_name,
    r.first_name,
    r.last_name,
    e.experiment_date,
    e.experiment_status
from Experiments e
join Projects p on e.project_id = p.project_id
join Researchers r on e.lead_researcher_id = r.researcher_id;

-- Project members
select 
	p.project_name,
    r.first_name,
    r.last_name,
    rp.roles
from Researcher_project rp
join Researchers r on rp.researcher_id = r.researcher_id
join Projects p on p.project_id = rp.project_id;

-- Bookings with equipment and researcher
select
	b.booking_id,
    eq.equipment_name,
    ex.experiment_title,
    r.first_name,
    r.last_name,
    b.booking_date,
    b.start_time,
    b.end_time,
    b.booking_status
from Bookings b
join Equipment eq on b.equipment_id = eq.equipment_id
join Experiments ex on b.experiment_id = ex.experiment_id
join Researchers r on b.researcher_id = r.researcher_id;

-- Samples with experiments title
select 
	s.sample_id,
    s.sample_type,
    s.quantity,
    s.storage_location,
    e.experiment_title
from Samples s
join Experiments e on s.experiment_id = e.experiment_id;

-- equipment used most often
select 
	eq.equipment_name,
    count(b.booking_id) as total_bookings
from Equipment eq
left join Bookings b on eq.equipment_id = b.equipment_id
group by eq.equipment_name
order by total_bookings desc;

-- number of expeiments per project
select
	p.project_name,
    count(e.experiment_id) as total_experiments
from Projects p
left join Experiments e on p.project_id = e.project_id
group by p.project_name;

-- Researchers assinged to most projects
select
	r.researcher_id,
    r.first_name,
    r.last_name,
    count(rp.project_id) as total_projects
from Researchers r
left join Researcher_project rp on r.researcher_id = rp.researcher_id
group by r.researcher_id , r.first_name , r.last_name
order by total_projects desc;

-- Projects with average result score above 80 
select
	p.project_name,
    avg(er.summary_score) as avg_score
from Projects p
join Experiments e on p.project_id = e.project_id
join Experiment_results er on e.experiment_id = er.experiment_id
group by p.project_name
having avg(er.summary_score) > 80;