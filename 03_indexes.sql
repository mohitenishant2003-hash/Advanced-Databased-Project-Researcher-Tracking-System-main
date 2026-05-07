create index idx_researcher_project_researcher on Researcher_Project(researcher_id);
create index idx_researcher_project_project on Researcher_Project(project_id);

create index idx_researcher_project_project on Experiments(project_id);
create index idx_researcher_project_lead_researcher on Experiments(lead_researcher_id);

create index idx_samples_experiments on Samples(sample_id);

create index idx_bookings_equipments on Bookings(equipment_id);
create index idx_bookings_experiment on Bookings(experiment_id);
create index idx_bookings_researcher on Bookings(researcher_id);
create index idx_bookings_date on Bookings(booking_date);

create index idx_result_experiment on Experiment_results(experiment_id);