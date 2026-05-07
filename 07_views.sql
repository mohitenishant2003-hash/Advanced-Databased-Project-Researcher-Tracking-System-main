use research_lab_db;

create view experiment_summary_view as
select
	e.experiment_id,
    e.experiment_title,
    p.project_name,
    r.first_name as lead_first_name,
    r.last_name as lead_last_name,
    e.experiment_date,
    e.experiment_status,
    er.summary_score
from Experiments e
join Projects p on e.project_id = p.project_id
join Researchers r on e.lead_researcher_id = r.researcher_id
left join Experiment_results er  on e.experiment_id = er.experiment_id;

select * from experiment_summary_view;
    