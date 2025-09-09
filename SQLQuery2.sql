select * from bank_loan 

select AVG(int_rate) as averge_int_rate from bank_loan

select ROUND(avg(int_rate),2) * 100 as average_int_rate from bank_loan

select round(avg(int_rate),2) * 100 as MTD_averge_int_rate from bank_loan
where month(issue_date)= 12 and year(issue_date)= 2021

select AVG(dti)* 100 as average_dti from bank_loan
 