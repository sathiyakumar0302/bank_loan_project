select * from bank_loan

-- 1.good loan application persentage---
SELECT 
      (COUNT(CASE WHEN LOAN_STATUS = 'FULLY PAID' OR LOAN_STATUS = 'CURRENT' THEN id END) * 100)
	  /
	   COUNT(ID) AS GOOD_LOAN_PERSENTAGE  FROM bank_loan

	--2.good loan total applications

	 select count(id) AS GOOD_LOAN_APPLICATION from bank_loan
	 where loan_status = 'Fully paid' or loan_status = 'Current'

	 --3.GOOD LOAN FUNDED AMMOUNT
	 SELECT SUM(loan_amount) AS GOOD_LOAN_FUNDED FROM bank_loan 
	 WHERE loan_status = 'FULLY PAID' OR LOAN_STATUS = 'CURRENT' 
	  
	  --4.good loan total received ammount
	  select sum(total_payment) as good_loan_received from bank_loan
	  where loan_status = 'fully paid' or loan_status= 'current'
select * from  bank_loan
