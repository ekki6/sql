CREATE DATABASE zoo;

CREATE TABLE species (
	id bigserial,
	name varchar(40),
	genus varchar(40),
	species varchar(40),
	family varchar(40)
);

CREATE TABLE individual (
	id bigserial,
	name varchar(40),
	nickname varchar(40)
);

INSERT INTO species (name, genus, species, family)
VALUES ('blep', 'Blepos', 'carbonara', 'bird');

INSERT INTO individual (name, nickname)
VALUES ('blep', 'Beepo');
