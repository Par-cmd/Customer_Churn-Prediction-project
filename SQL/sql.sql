use self_project_churn;

select * from cleaned_data;

select 
	max(monthly_income) as max,
    min(monthly_income) as min
from cleaned_data;

select 
	*
from cleaned_data
order by monthly_income desc;

select 
	*
from cleaned_data
where monthly_spend >= 3000 and churn = 1;

select 
	*,
case 
	when monthly_income >= 50000 then 'High value customer' 
    when monthly_income <  50000 then 'midiuem value customer'
    else 'low value customer' end as customer_segment
FROM cleaned_data;

select distinct city
from cleaned_data;

SELECT *
FROM cleaned_data
WHERE monthly_income > 50000
  AND churn = 0;
  
select 
	city,
    count(*) as total
from cleaned_data
group by city ;



UPDATE cleaned_data
SET subscription_type = 'Basic'
WHERE subscription_type = 'basic';

UPDATE cleaned_data
SET subscription_type = 'standard'
WHERE subscription_type = 'Standrd';


select 
	subscription_type,
    count(monthly_spend)
from cleaned_data
group by subscription_type ;

select 
	subscription_type,
    round(sum(monthly_spend),2) as total_sum
from cleaned_data
group by subscription_type ;

SELECT
    gender,
    city,
    monthly_income,
    RANK() OVER (
        PARTITION BY city
        ORDER BY monthly_income DESC
    ) AS city_rank
FROM cleaned_data;

SELECT
    gender,
    city,
    monthly_income,
    FIRST_VALUE(monthly_income) OVER (
        PARTITION BY city
        ORDER BY monthly_income DESC
    ) AS highest_city_income
FROM cleaned_data;

select
	customer_id,
    monthly_income
from cleaned_data
where monthly_income > (select avg(monthly_income) from cleaned_data);
    