--index on bike id in the trips table, used to test Q3 after indexing
CREATE INDEX idx_bike_id
ON trips(bike_id);

--PostgreSQL only: refresh statistics so the optimizer sees the new index
--ANALYZE trips;
