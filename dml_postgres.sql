--PostgreSQL: run with psql from the root of the repository
BEGIN;

\copy stations FROM 'data/transformed/stations.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy bicycles FROM 'data/transformed/bicycles.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy trips FROM 'data/transformed/trips.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COMMIT;

--collect table statistics for the query optimizer
ANALYZE stations;
ANALYZE bicycles;
ANALYZE trips;
