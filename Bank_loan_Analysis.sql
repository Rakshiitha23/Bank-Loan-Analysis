# Overall KPI query
select count(*) as total_applications,
	   sum(loan_amount) as total_funded_amount,
       sum(total_payment) as total_amount_received,
       round(avg(int_rate)*100,2) as average_interest_rate_pct,
       round(avg(dti)*100,2) as average_dti_pct
       from loan;
       
# loan-status summary
select loan_status,
       count(*) as applications,
       sum(loan_amount) as funded_amount,
       sum(total_payment) as amount_received,
       round(avg(int_rate)*100,2) as average_int_rate_pct,
       round(avg(dti)*100,2) as average_dti_pct
       from loan
       group by loan_status
       order by applications desc;
       
# Good-loan and bad-loan percentage
select loan_quality,
       count(*) as loan_status,
       round(count(*)*100.0 / sum(count(*)) over(),2) as loan_percentage,
       sum(loan_amount) as funded_amount,
       sum(total_payment) as amount_received
       from loan
       group by loan_quality;

# Monthly loan trend
select issue_year, issue_month_no,issue_month_name,
       count(*) as applications,
       sum(loan_amount) as funded_amount,
	   sum(total_payment) as amount_received
       from loan
       group by issue_year, issue_month_no, issue_month_name
       order by issue_year, issue_month_no;
	
#loan purpose analysis
select purpose,
       count(*) as applications,
       sum(loan_amount) as funded_amount,
       sum(total_payment) as amount_received,
       round(avg(int_rate)*100,2) as average_int_rate_pct,
       round(avg(dti)*100,2) as average_dti_pct
       from loan
       group by purpose
       order by applications desc;
	
# Charged-off rate by purpose
select purpose,
       count(*) as applications,
       sum(case
            when loan_status='Charged Off'
            then 1 else 0
            end) as charged_off_loans,
		 round(100.0*sum(case
			 when loan_status='Charged Off'
			 then 1 else 0
			 end) / count(*),2) as charged_off_rate_pct
		from loan
		group by purpose
		having count(*)>=90
		order by charged_off_loans desc;
   
# Risk by loan grade
select grade,
       count(*) as applications,
       sum(loan_amount) as funded_amount,
       round(avg(int_rate)*100,2) as average_interest_rate_pct,
       sum( case
            when loan_status='Charged Off'
            then 1 else 0
            end) as charged_off_loans,
		round(100.0* sum(case
				when loan_status='Charged Off'
				then 1 else 0
                end ) / count(*),2) as charged_off_rate_pct
		from loan
        group by grade
        order by charged_off_rate_pct desc;
        
# Risk by loan term
select term_months,
       count(*) as applications,
       sum(loan_amount) as funded_amount,
       round(100.0*sum(
               case
                 when loan_status='Charged Off'
                 then 1 else 0
                 end) / count(*),2) as charged_off_rate_pct
	   from loan
       group by term_months
       order by charged_off_rate_pct desc;
       
# Home-ownership analysis
select home_ownership,
       count(*) as applications,
       sum(loan_amount) as funded_amount,
       round(avg(annual_income),2) as average_income,
       round(100.0*sum(
                  case
                    when loan_status='Charged Off'
                    then 1 else 0
                    end) / count(*),2) as charged_off_rate_pct
	   from loan
       group by home_ownership
       order by applications desc;
       
# State analysis
select address_state,
       count(*) as applications,
       sum(loan_amount) as funded_amount,
       sum(total_payment) as amount_received,
       round(100.0*sum(
               case
                 when loan_status='Charged Off'
                 then 1 else 0
                 end) / count(*),2) as charge_off_rate_pct
		from loan
        group by address_state
        order by funded_amount desc
        limit 10;
			
# DTI category has highest charged-off rate
SELECT
    CASE
        WHEN dti < 0.10 THEN 'Low DTI'
        WHEN dti < 0.20 THEN 'Medium DTI'
        ELSE 'High DTI'
    END AS dti_category,

    COUNT(*) AS total_loans,

    SUM(CASE
        WHEN loan_status = 'Charged Off'
        THEN 1 ELSE 0
    END) AS charged_off_loans,

    ROUND(
        100.0 * SUM(CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END) / COUNT(*), 2
    ) AS charged_off_rate

FROM loan
GROUP BY dti_category
ORDER BY charged_off_rate DESC;
