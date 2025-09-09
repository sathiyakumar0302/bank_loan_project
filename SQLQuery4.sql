select* from bank_loan

--bad loan appplication percentage

select 
       (count(case when loan_status = 'charged off' then id end )*100 )
	   /
	   count(id) AS bad_loan_perscentage from bank_loan

	   --BAD LOAN APPLICATIONS
	
	SELECT COUNT(LOAN_STATUS) AS BAD_LOAN_APPLICATIOONS FROM BANK_LOAN
	WHERE LOAN_STATUS = 'CHARGED OFF'

	--BAD LOAN FUNDED AMMOUNT

	SELECT SUM(loan_amount) as bad_loan_funded_ammount from bank_loan
	where loan_status = 'charged off'

	--bad loan total received
	select sum(total_payment) as bad_total_received_ammount from bank_loan
	where loan_status = 'charged off'

	--loan staus grid view

	select 
	loan_status,
	count(id) as total_applications,
	sum(loan_amount) as total_funded_ammount,
	sum(total_payment) as total_amount_received,
	round(avg(int_rate),2)* 100 as average_interest_rate,
	round(avg(dti),2)*100 as average_dti
	from bank_loan
    group by 
    loan_status

	--grid view mtd
	
     select loan_status,
	 sum(loan_amount) as mtd_total_funded,
	 sum(total_payment) as mtd_tota_ammout_received
	   from bank_loan
	   where month(issue_date) =12
	   group by loan_status
 
    --month trend by issue date --grid view
	  
	  select
	 month(issue_date)as month_number,
	 DATENAME (month,issue_date)as month_name,
	 sum(loan_amount) as  total_funded,
	 sum(total_payment) as tota_ammout_received
	   from bank_loan
	group by month(issue_date),datename(month,issue_date)
	order by month (issue_date)

--Regional Analysis by State 

     select address_state,
	 count(id) as total_applications,
	  sum(loan_amount) as  total_funded,
	 sum(total_payment) as tota_ammout_received
	   from bank_loan
	   group by address_state
	   order by count(id) desc

	   --employee Term Analysis
	   select emp_length,
	 count(id) as total_applications,
	  sum(loan_amount) as  total_funded,
	 sum(total_payment) as tota_ammout_received
	   from bank_loan
	   group by emp_length
	   order by count(id) desc

		--long term analaysis

       select 
	          term,
       count(id) as total_applications,
	    sum(loan_amount) as  total_funded,
	   sum(total_payment) as tota_ammout_received
	   from bank_loan
	   group by term
	   order by term

	   --Loan Purpose Breakdown
	   
	   select 
	          purpose,
       count(id) as total_applications,
	    sum(loan_amount) as  total_funded,
	   sum(total_payment) as tota_ammout_received
	   from bank_loan
	   group by   purpose
	   order by count(id)

	   --Home Ownership Analysis
	     
	   select 
	         home_ownership,
         count(id) as total_applications,
	    sum(loan_amount) as  total_funded,
	   sum(total_payment) as tota_ammout_received
	   from bank_loan
	   group by  home_ownership
	   order by count(id)


        	  