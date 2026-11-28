CREATE TABLE bank_account(account_no INT,account_holder_name VARCHAR(50),transaction_date date,transaction_type VARCHAR(50),transaction_amount NUMERIC(10,2));
SELECT * FROM public.bank_account;

INSERT INTO public.bank_account
(account_no, account_holder_name, transaction_date, transaction_type, transaction_amount)
VALUES
(1001, 'Ravi Sharma', '2023-07-01', 'Deposit', 5000.00),
(1001, 'Ravi Sharma', '2023-07-05', 'Withdrawal', 1000.00),
(1001, 'Ravi Sharma', '2023-07-10', 'Deposit', 2000.00),
(1002, 'Priya Gupta', '2023-07-02', 'Deposit', 3000.00),
(1002, 'Priya Gupta', '2023-07-08', 'Withdrawal', 500.00),
(1003, 'Vikram Patel', '2023-07-04', 'Deposit', 10000.00),
(1003, 'Vikram Patel', '2023-07-09', 'Withdrawal', 2000.00);
 --1
 SELECT account_no,account_holder_name,
 sum( CASE WHEN transaction_type ='Deposit' THEN transaction_amount ELSE -transaction_amount  END ) AS total_balance
 FROM public.bank_account
 GROUP BY account_no,account_holder_name;
 ORDER BY account_no;

