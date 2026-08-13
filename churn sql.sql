use churndb;
select* from customer_churn;
select count(*) from customer_churn;

-- total churn customer
select count(*) from customer_churn
where churn="yes";

-- Churn rate
select round(sum(case when churn="yes" then 1 else 0 end)*100/
count(*),2) as churn_rate
from customer_churn;

-- Average Monthly Charge
select round(avg(monthly_charges),2) as avg_monthly_charge
 from customer_churn;
 
 -- Average tenure
 select round(avg(tenure_months),2) as avg_tenure_months
 from customer_churn;

-- churn by contract type
select contract_type,count(*) as customers from customer_churn group by contract_type;

-- churn by internet service
select internet_service,count(*) as customers from customer_churn group by internet_service;

-- churn by state
select state,count(*) from customer_churn
where churn="yes"
group by state
order by 2 desc;

-- payment method wise customers
select payment_method,count(*) from customer_churn
group by payment_method;

-- subscription type
select subscription_type, count(*) from customer_churn 
group by subscription_type;

-- highest revenue states
select state,round(sum(total_charges),2) as state_charges
from customer_churn
group by state
order by sum(total_charges) desc;

-- avg charges by contract
select contract_type ,
round(avg(monthly_charges),2) from customer_churn;

-- senior citizen churn
select senior_citizen, count(*) from customer_churn
where churn="yes"
group by senior_citizen;

-- top 10 high value customers
select customer_name,customer_value from customer_churn
order by customer_value desc
limit 10;

-- customer without tech support
select* from customer_churn
where tech_support="no";

