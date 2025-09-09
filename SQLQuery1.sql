select * from bank_loan

select count(id) as total_loan_application from bank_loan

select count(id) as total_loan_application from bank_loan
where month(issue_date) =12 and year(issue_date) =2021

select count(id) as PMTD_total_loan_application from bank_loan
where month(issue_date) =11 and year(issue_date) =2021

SELECT SUM(total_payment) as total_ammount_received from bank_loan
