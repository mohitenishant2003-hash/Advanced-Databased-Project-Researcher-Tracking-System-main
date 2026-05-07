use research_lab_db;

select COUNT(*) from Researchers;
select COUNT(*) from Projects;
select COUNT(*) from Researcher_project;
select COUNT(*) from Equipment;
select COUNT(*) from Experiments;
select COUNT(*) FROM Samples;
select COUNT(*) from Bookings;
select COUNT(*) from Experiment_results;

select e.experiment_title, p.project_name, r.first_name, r.last_name
from Experiments e
join Projects p on e.project_id = p.project_id
join Researchers r on e.lead_researcher_id = r.researcher_id
limit 10;