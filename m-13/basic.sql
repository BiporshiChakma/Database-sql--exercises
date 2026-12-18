--crate a new db

create database school;

--delete db
--drop database database_name;
create table person(
  id serial primary key,
  username varchar(50) unique,
  email varchar(50) unique,
  age int check (age>=20),
  isActive boolean default true
)

--drop table if exists students;

insert into person (id,username,email,age,isActive)
values
(1,'mizan','mizan@mail.com',28,true);

--select * from person

insert into person (username,email,age,isActive)
values
('mizan1','mizan1@mail.com',28,true),
('kamal','kamal@gmail.com',22,true),
('sim','sim@gmail.com',25,true);

