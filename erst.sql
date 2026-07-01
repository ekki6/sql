/*
create table stars (
    id integer generated always as identity primary key,
    name varchar(20),
    distance numeric,
    num_planets integer
);
*/
insert into stars (name, distance, num_planets)
values ('Sol', 0, 9);

insert into stars (name, distance, num_planets)
values ('Proxima Centauri', 4.24, 0);


