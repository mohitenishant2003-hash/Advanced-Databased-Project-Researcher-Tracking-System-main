use research_lab_db;

delimiter //

create procedure ReserveEquipmentTransaction(
    in p_equipment_id int,
    in p_experiment_id int,
    in p_researcher_id int,
    in p_booking_date date,
    in p_start_time time,
    in p_end_time time
)
begin
    declare equipment_exists int default 0;
    declare experiment_exists int default 0;
    declare researcher_exists int default 0;

    start transaction;
	select count(*) into equipment_exists
    from Equipment
    where equipment_id = p_equipment_id
      and  equipment_status = 'Available'
    for update;

    select count(*) into experiment_exists
    from Experiments
    where experiment_id = p_experiment_id;

    select count(*) into researcher_exists
    from Researchers
    where researcher_id = p_researcher_id;

    if equipment_exists = 0 or experiment_exists = 0 or researcher_exists = 0 then
        rollback;
        select 'Transaction failed: invalid equipment, experiment, or researcher' as message;
    else
        insert into Bookings (
            equipment_id, experiment_id, researcher_id,
            booking_date, start_time, end_time, booking_status
        )
        values (
            p_equipment_id, p_experiment_id, p_researcher_id,
            p_booking_date, p_start_time, p_end_time, 'Confirmed'
        );

        update Equipment
        set equipment_status = 'Reserved'
        where equipment_id = p_equipment_id;

        commit;
        select 'Transaction successful: booking created and equipment reserved' as message;
    end if;
end //

delimiter ;

call ReserveEquipmentTransaction(
    2,        -- equipment_id
    2,        -- experiment_id
    2,       -- researcher_id
    '2026-03-23', -- booking_date
    '10:00:00', -- start_time
    '12:00:00'  -- end_time
);

select * from Bookings;

select * from Equipment where equipment_id = 2;