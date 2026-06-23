select 
case when amount > 500 then 'high' else 'low'
end as risk_level,
count(*) as total,
sum(class) as fraud_caught,
round(sum(class)*100.0/count(*),2) as fraud_rate
from transactions
group by risk_level;