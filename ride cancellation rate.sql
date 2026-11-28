CREATE TABLE trips(id serial PRIMARY KEY,client_id INT,driver_id INT,city_id INT,status VARCHAR(50),request_at date );
SELECT * FROM public.trips;
INSERT INTO public.trips
(id, client_id, driver_id, city_id, status, request_at)
VALUES
(1, 1, 10, 1, 'completed', '2023-07-12'),
(2, 2, 11, 1, 'cancelled_by_driver', '2023-07-12'),
(3, 3, 12, 6, 'completed', '2023-07-12'),
(4, 4, 13, 6, 'cancelled_by_client', '2023-07-12'),
(5, 1, 10, 1, 'completed', '2023-07-13'),
(6, 2, 11, 6, 'completed', '2023-07-13'),
(7, 3, 12, 6, 'completed', '2023-07-13'),
(8, 2, 12, 12, 'completed', '2023-07-14'),
(9, 3, 10, 12, 'completed', '2023-07-14'),
(10, 4, 13, 12, 'cancelled_by_driver', '2023-07-14');
CREATE TABLE users(user_id INT,banned VARCHAR(50),rolee VARCHAR(50));
SELECT * FROM public.users;
INSERT INTO public.users (user_id, banned, rolee)
VALUES
(1, 'No', 'client'),
(2, 'Yes', 'client'),
(3, 'No', 'client'),
(4, 'No', 'client'),
(10, 'No', 'driver'),
(11, 'No', 'driver'),
(12, 'No', 'driver'),
(13, 'No', 'driver');
--1
SELECT t.request_at,Round(SUM(CASE WHEN t.status = 'cancelled_by_driver' THEN 1 WHEN t.status = 'cancelled_by_client' THEN 1 ELSE 0 END)::NUMERIC / COUNT(t.id),2) AS cancellation_rate FROM public.trips t
JOIN public.users c ON t.client_id = c.user_id 
JOIN public.users d ON t.driver_id = d.user_id
WHERE c.banned = 'No'AND d.banned = 'No'
GROUP BY t.request_at;