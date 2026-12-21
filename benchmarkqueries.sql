--Q1 whether duration of trips is related to gender, number of trips by each gender
EXPLAIN ANALYZE
SELECT
gender,
COUNT(*) AS total_trips,
AVG(trip_duration)  AS avg_duration
FROM trips
WHERE gender IN (1, 2)
--exclude unknown gender (0)
GROUP BY gender
ORDER BY gender;

--Q2 whether avg duration of trip is related to subscriber status, with total number of trips by each subscriber status
EXPLAIN ANALYZE
SELECT
user_type,
COUNT(*) AS total_trips,
AVG(trip_duration) AS avg_duration
FROM trips
GROUP BY user_type
ORDER BY user_type;

--Q3 find the statistics for a specific bicycle
EXPLAIN ANALYZE
SELECT
b.bike_id,
COUNT(*) AS total_trips,
AVG(t.trip_duration) AS avg_duration,
SUM(t.trip_duration) AS total_duration
FROM bicycles b
JOIN trips t ON b.bike_id = t.bike_id
WHERE b.bike_id = 16612
GROUP BY b.bike_id;

--create the index on bike id (same as ddl_indexes.sql), then run Q3 5 more times
CREATE INDEX idx_bike_id
ON trips(bike_id);

--Q3 (indexed) find the statistics for a specific bicycle after indexing
EXPLAIN ANALYZE
SELECT
b.bike_id,
COUNT(*) AS total_trips,
AVG(t.trip_duration) AS avg_duration,
SUM(t.trip_duration) AS total_duration
FROM bicycles b
JOIN trips t ON b.bike_id = t.bike_id
WHERE b.bike_id = 16612
GROUP BY b.bike_id;

--Q4 find the most popular routes between two stations
EXPLAIN ANALYZE
WITH routes AS (
SELECT LEAST(start_station_id, end_station_id) AS station_a, GREATEST(start_station_id, end_station_id) AS station_b, COUNT(*) AS total_trips
FROM trips
GROUP BY LEAST(start_station_id, end_station_id), GREATEST(start_station_id, end_station_id))
SELECT s1.station_name AS station_a, s2.station_name AS station_b, r.total_trips
FROM routes r
JOIN stations s1 ON r.station_a = s1.station_id
JOIN stations s2 ON r.station_b = s2.station_id
ORDER BY r.total_trips DESC, r.station_a, r.station_b
LIMIT 20;
