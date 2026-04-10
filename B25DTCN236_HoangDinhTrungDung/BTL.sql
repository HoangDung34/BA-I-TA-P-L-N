create database managerStudent;
use managerStudent;

create table Class (
	idClass int primary key,
    nameClass varchar(50) not null,
    year int not null
);

create table Student (
	id int primary key,
    name varchar(50) not null,
    dateOfBirth date not null,
    idClass int,
    constraint class_student 
	foreign key (idClass) references Class(idClass)
	on delete set null
);

create table Subject (
	idSubject int primary key,
    nameSubject varchar(50) not null,
    numberCredit int check (numberCredit > 0)
);

create table Enrollment (
	idStudent int,
    idSubject int,
    dateRegis date,
    primary key (idStudent, idSubject),
    constraint student_enrollment 
	foreign key (idStudent) references Student(id),
    constraint subject_enrollment 
	foreign key (idSubject) references Subject(idSubject)
);