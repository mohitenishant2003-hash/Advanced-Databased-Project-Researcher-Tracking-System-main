insert into Researchers(first_name , last_name , email , phone , specialization , join_date)
values
('Aisha' , 'Khan' , 'aisha.khan@lab.com' , '45556558546' , 'Biochemistry' , '2024-01-10'),
('Omar' , 'Rahman' , 'omar.rhaman@lab.com' , '45556558785' , 'Genetics' , '2024-02-15');

insert into Projects (project_name , start_date , end_date , project_status , funding_amount)
values
('Cncer Biomarker Study' ,'2025-01-01', null , 'Active' , 50000.0),
('Crop Resistance Analysis' ,'2025-02-01', null , 'Active' , 35000.0);

insert into Researcher_project(researcher_id , project_id , roles , assinged_date)
values
(1,1,'Lead Scientist' , '2025-01-05'),
(2,2,'Analyst' , '2025-02-05');

insert into Equipment(equipment_name , category , purchase_date , equipment_status , location , calibration_due_date)
values
('Centrifuge X1' , 'Lab Device'  , '2023-06-01' , 'Available' , 'Room A' , '2026-06-01'),
('Microscope pro' , 'Imaging'  , '2023-09-15' , 'Available' , 'Room B' , '2026-09-15');

insert into Experiments(project_id , lead_researcher_id , experiment_title , experiment_date , experiment_status , objectives)
values 
(1,1,'Serum Protien Isolation' , '2026-03-20' , 'Planned' , 'Identify serium protien markers'),
(2,2,'Leaf Cell Resistance Test' , '2026-03-22' , 'Planned' , 'Measure resistance indicators');

insert into Samples(experiment_id,sample_type , collection_date , quantity , storage_location)
values
(1, 'Blood Serum' , '2026-03-19' , 12 , 'Freezer A'),
(2, 'Leaf Tissue' , '2026-03-21' , 20 , 'Cold Rack B');


insert into Bookings(equipment_id , experiment_id , researcher_id , booking_date, start_date , end_time, booking_status)
values
(1,1,1, '2026-03-20' , '10:00:00' , '12:00:00' , 'Scheduled'),
(2,2,2, '2026-03-22' , '09:00:00' , '11:00:00' , 'Scheduled');

insert into Experiment_results(experiment_id , recorded_at , result_status , summary_score , approved_by)
values
(1,'2026-03-20 15:00:00' , 'Pending Review' , 82.50 , 1),
(2,'2026-03-22 14:30:00' , 'Approved' , 90.00 , 2);

Select * from Researchers;
select * from Projects;
select * from Equipment;
select * from Experiments;