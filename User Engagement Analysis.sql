CREATE TABLE posts(post_id serial PRIMARY KEY,post_content VARCHAR(50),post_date TIMESTAMP);
SELECT * FROM public.posts;
INSERT INTO public.posts (post_id, post_content, post_date)
VALUES
(1, 'Lorem ipsum dolor sit amet', '2023-08-25 10:00:00'),
(2, 'Exploring the beauty of nature', '2023-08-26 15:30:00'),
(3, 'Unveiling the latest tech trends', '2023-08-27 12:00:00'),
(4, 'Journey into the world of literature', '2023-08-28 09:45:00'),
(5, 'Capturing the essence of city life', '2023-08-29 16:20:00');

CREATE TABLE user_reactions(reaction_id INT,user_id INT,post_idd INT REFERENCES public.posts(post_id),reaction_type VARCHAR(10),reaction_date TIMESTAMP);
SELECT * FROM public.user_reactions;
INSERT INTO public.user_reactions
(reaction_id, user_id, post_idd, reaction_type, reaction_date)
VALUES
(1, 101, 1, 'like', '2023-08-25 10:15:00'),
(2, 102, 1, 'comment', '2023-08-25 11:30:00'),
(3, 103, 1, 'share', '2023-08-26 12:45:00'),
(4, 101, 2, 'like', '2023-08-26 15:45:00'),
(5, 102, 2, 'comment', '2023-08-27 09:20:00'),
(6, 104, 2, 'like', '2023-08-27 10:00:00'),
(7, 105, 3, 'comment', '2023-08-27 14:30:00'),
(8, 101, 3, 'like', '2023-08-28 08:15:00'),
(9, 103, 4, 'like', '2023-08-28 10:30:00'),
(10, 105, 4, 'share', '2023-08-29 11:15:00'),
(11, 104, 5, 'like', '2023-08-29 16:30:00'),
(12, 101, 5, 'comment', '2023-08-30 09:45:00');
--1 
SELECT p.post_id,p.post_content,count( CASE WHEN reaction_type = 'like' THEN reaction_type END) AS numl_likes,count( CASE WHEN reaction_type = 'comment' THEN reaction_type END) AS num_comments, count( CASE WHEN reaction_type = 'share' THEN reaction_type END) AS num_shares FROM public.posts p JOIN public.user_reactions u ON p.post_id = u.post_idd WHERE p.post_id = 2
GROUP BY p.post_id,p.post_content;
--2 
SELECT date_trunc( 'day',reaction_date)::date AS reaction_day,count(DISTINCT user_id) AS distinct_users,count(reaction_id) AS total_reactions,ROUND(count(reaction_id)::NUMERIC / count(DISTINCT user_id),4) AS avg_reactions_per_user FROM public.user_reactions 
GROUP BY date_trunc( 'day',reaction_date):: date;
--3
SELECT p.post_id,p.post_content,count(u.reaction_id) AS total_reactions FROM public.posts p
JOIN public.user_reactions u ON p.post_id = u.post_idd 
GROUP BY p.post_id,p.post_content
ORDER BY p.post_id  LIMIT 3;
