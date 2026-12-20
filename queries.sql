SET search_path TO bookings, public;
SET TIME ZONE 'UTC';

-- 1. Аэропорты Москвы
SELECT * FROM airports_data WHERE city->>'ru' = 'Москва';

-- 2. Самолёты Airbus по дальности
SELECT * FROM airplanes_data WHERE model->>'en' LIKE 'Airbus%' ORDER BY range;

-- 3. Последние 20 прибывших рейсов
SELECT r.route_no, r.departure_airport, r.arrival_airport, a.airport_name->>'ru' AS departure_airport_name, f.actual_arrival FROM routes AS r JOIN airports_data AS a ON a.airport_code = r.departure_airport JOIN flights AS f ON f.route_no = r.route_no WHERE f.status = 'Arrived' ORDER BY f.actual_arrival DESC LIMIT 20;
