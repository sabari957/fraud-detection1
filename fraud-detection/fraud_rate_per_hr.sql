select
floor(time/3600) % 24 as hour_of_day,
count(*) as total_txns,
sum(class) as fraud_count,
round(avg(class)*100,2) as fraud_pct
from transactions
group by hour_of_day
order by fraud_pct desc;