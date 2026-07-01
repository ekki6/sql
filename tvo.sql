/*
CREATE table glob (
    id integer GENERATED ALWAYS AS IDENTITY,
    num integer,
    mem date,
    blob text);

INSERT INTO glob (num, mem, blob) 
VALUES
    (911, now(), 'coelacanth');


*/

COPY glob TO '/Users/robbie/sql/arggg.txt'
WITH (FORMAT CSV, HEADER, DELIMITER '|');
