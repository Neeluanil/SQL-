CREATE TABLE ad_performance(adid INT,VIEWS NUMERIC,clicks NUMERIC,costt NUMERIC(10,2));

SELECT * FROM public.ad_performance;

INSERT INTO public.ad_performance (adid, VIEWS, clicks, costt)
VALUES
(1, 1000, 50, 20.5),
(2, 800, 30, 15.2),
(3, 1200, 80, 25.7),
(4, 600, 20, 10.9),
(5, 1500, 120, 40.3);

SELECT *,ROUND(clicks/VIEWS * 100,1) AS CTR
 FROM public.ad_performance
 ORDER BY CTR DESC;