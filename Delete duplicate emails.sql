CREATE TABLE emails(id INT,NAME VARCHAR(10),email VARCHAR (50),phone_no VARCHAR(50));

SELECT * FROM public.emails;

INSERT INTO public.emails (id, NAME, email, phone_no)
VALUES
(1, 'Rahul', 'rahul@exmple.com', '9839473902'),
(2, 'Rohit', 'rohit@exmple.com', '9883782971'),
(3, 'Suresh', 'rahul@exmple.com', '7654321098'),
(4, 'Manish', 'manish@exmple.com', '8927394619'),
(5, 'Amit', 'amit@exmple.com', '9399303840'),
(6, 'Rahul', 'rahul@exmple.com', '9737466147');
--identify duplicate emails
SELECT email,count( * ) FROM public.emails 
GROUP BY email
HAVING count( * )>1;
--delete duplicates
DELETE FROM public.emails a USING public.emails b 
WHERE a.email = b.email 
AND a.ctid>b.ctid;