--Q1 whether duration of trips is related to gender, number of trips by each gender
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
SELECT
user_type,
COUNT(*) AS total_trips,
AVG(trip_duration) AS avg_duration
FROM trips
GROUP BY user_type
ORDER BY user_type;

--Q3 find the statistics for a specific bicycle
--trip_duration is in seconds, so total_duration is the total time the bike was ridden in seconds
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
--LEAST and GREATEST count A to B and B to A as the same route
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
