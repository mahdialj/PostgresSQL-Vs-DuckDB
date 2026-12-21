--DuckDB: run from the root of the repository so the relative paths resolve
BEGIN;

COPY stations
FROM 'data/transformed/stations.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY bicycles 
FROM 'data/transformed/bicycles.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY trips 
FROM 'data/transformed/trips.csv' 
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COMMIT;
