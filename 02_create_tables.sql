use research_lab_db;

create table Researchers(
	researcher_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique,
    phone varchar(20),
    specialization varchar(100),
    join_date date not null
);


create table Projects(
	project_id int auto_increment primary key,
    project_name varchar(100) not null,
    start_date date not null,
    end_date date,
    project_status varchar(30) not null,
    funding_amount decimal(12,2)
);

create table Researcher_project(
	researcher_project_id int auto_increment primary key,
    researcher_id int not null,
    project_id int not null,
    roles varchar(50),
    assinged_date date not null,
    foreign key(researcher_id) references Researchers(researcher_id),
    foreign key(project_id) references Projects(project_id)
);

create table Equipment(
	equipment_id int auto_increment primary key,
    equipment_name varchar(100) not null,
    category varchar(50),
    purchase_date date,
    equipment_status varchar(30) not null,
    location varchar(100),
    calibration_due_date date
);

create table Experiments(
	experiment_id int auto_increment primary key,
    project_id int not null,
    lead_researcher_id int not null,
    experiment_title varchar(150) not null,
    experiment_date date not null,
    experiment_status varchar(30) not null,
    objectives text,
    foreign key(project_id) references Projects(project_id),
    foreign key(lead_researcher_id) references Researchers(researcher_id)
);

create table Samples(
	sample_id int auto_increment primary key,
    experiment_id int not null,
    sample_type varchar(50) not null,
    collection_date date not null,
    quantity int not null,
    storage_location varchar(100),
    foreign key(experiment_id) references Experiments(experiment_id)
);

create table Bookings(
	booking_id int auto_increment primary key,
    equipment_id int not null,
    experiment_id int not null,
    researcher_id int not null,
    booking_date date not null,
    start_time time not null,
    end_time time not null,
    booking_status varchar(30) not null,
    foreign key(equipment_id) references Equipment(equipment_id),
    foreign key(experiment_id) references Experiments(experiment_id),
    foreign key(researcher_id) references Researchers(researcher_id)
);

create table Experiment_results(
	result_id int auto_increment primary key,
    experiment_id int not null,
    recorded_at datetime not null,
    result_status varchar(30) not null,
    summary_score decimal(5,2),
    approved_by int,
    foreign key (experiment_id) references Experiments(experiment_id),
    foreign key (approved_by) references Researchers(researcher_id)
);

show tables;