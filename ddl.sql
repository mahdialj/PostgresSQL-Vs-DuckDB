DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS bicycles;
DROP TABLE IF EXISTS stations;

CREATE TABLE stations (
station_id INTEGER PRIMARY KEY,
station_name VARCHAR(255),
latitude DOUBLE PRECISION,
longitude DOUBLE PRECISION,
CHECK (latitude BETWEEN -90 AND 90),
CHECK (longitude BETWEEN -180 AND 180)
);

CREATE TABLE bicycles (
bike_id INTEGER PRIMARY KEY
);

CREATE TABLE trips (
trip_id BIGINT PRIMARY KEY,
bike_id INTEGER NOT NULL REFERENCES bicycles(bike_id),
trip_duration INTEGER NOT NULL,
started_at TIMESTAMP NOT NULL,
ended_at TIMESTAMP NOT NULL,
start_station_id INTEGER NOT NULL REFERENCES stations(station_id),
end_station_id INTEGER NOT NULL REFERENCES stations(station_id),
user_type VARCHAR(16),
gender INTEGER,
birth_year INTEGER,
CHECK (trip_duration >= 0),
CHECK (ended_at >= started_at),
CHECK (user_type IN ('Customer', 'Subscriber')),
CHECK (gender IN (0, 1, 2))
);