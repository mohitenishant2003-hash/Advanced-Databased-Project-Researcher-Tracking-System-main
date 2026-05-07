use research_lab_db;

-- Procedure 1 
delimiter //

create procedure GetProjectExperimentSummary(in p_project_id int)
begin
	select
		p.project_name,
        count(distinct e.experiment_id) as total_expeirments,
        count(distinct b.booking_id) as total_bookings,
        avg(er.summary_score) as avg_result_score
	from Projects p
    left join Experiments e on p.project_id = e.project_id
    left join Bookings b on e.experiment_id = b.experiment_id
    left join Experiment_results er on e.experiment_id = er.experiment_id
    where p.project_id = p_project_id
    group by p.project_name;
end //

delimiter ;

call GetProjectExperimentSummary(1);

-- Procedure 2 

delimiter //
create procedure ReservedEquipment(
	in p_equipment_id int,
    in p_experiment_id int,
    in p_researcher_id int,
    in booking_date date,
    in p_start_time time,
    in p_end_time time
)
begin
	declare equipment_exists int default 0;
    declare conflicting_bookings int default 0;
    
    select count(*) into equipment_exists
    from Equipment
    where equipment_id = p_equipment_id
		and equipment_status = 'Available';
        
	select count(*) into conflicting_bookings
    from Bookings
    where equipment_id = p_equipment_id
		and booking_date = p_booking_id
        and booking_status in ('Scheduled' , 'Confirmed')
        and(
			(p_start_time between start_time and end_time)
            or(p_end_time between start_time and end_time)
            or(start_time between p_start_time and p_end_time)
        );
	
    if equipment_exists = 0 then
		select 'Reservation failed : Equipment not avialable' as message;
	elseif conflicting_bookings > 0 then
		select 'Reservation failed : Time slot conflict exist' as message;
	else
		insert into Bookings (
			equipment_id , experiment_id , researcher_id , booking_date , start_time , end_time , booking_status
        )
        values(
			p_equipment_id , p_experiment_id , p_researcher_id , p_booking_date , p_start_time , p_end_time , 'Scheduled'
        );
        
        select 'Reservation successful' as message;
	end if;
end //

delimiter ;

-- to do call 2nd procedure  
