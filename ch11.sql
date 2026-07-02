/*
CREATE TABLE us_exports (
    year smallint,
    month smallint,
    citrus_export_value bigint,	
    soybeans_export_value bigint
);
*/

COPY us_exports
FROM '/tmp/us_exports.csv'
WITH (FORMAT CSV, HEADER);


