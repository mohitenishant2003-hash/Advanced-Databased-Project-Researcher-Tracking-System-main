use research_lab_db;

create table Booking_log(
	log_id int auto_increment primary key,
	booking_id int,
	equipment_id int,
    experiment_id int,
	researcher_id int,
    booking_date date,
    start_time time,
    end_time time,
    log_timestamp timestamp default current_timestamp
);

delimiter //
 create trigger log_booking_insert
 after insert on Bookings
 for each row
 begin 
	insert into Booking_Log (
        booking_id, equipment_id, experiment_id, researcher_id,
        booking_date, start_time, end_time
    )
    values (
        new.booking_id, new.equipment_id, new.experiment_id, new.researcher_id,
        new.booking_date, new.start_time, new.end_time
    );
end //
delimiter //

insert into Bookings(equipment_id , experiment_id , researcher_id , booking_date, start_time , end_time, booking_status)
values
(1,1,1, '2026-03-23' , '10:00:00' , '12:00:00' , 'Scheduled');

select * from Booking_log;