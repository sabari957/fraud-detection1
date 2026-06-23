select 
floor(time/3600) as hour_bucket,
count(*) as total_transactions,
sum(class) as fraud_count,
round(avg(amount),2) as avg_fraud_amount,
round(avg(count(*)) over(order by floor(time/3600)),2) as rolling_avg from transactions
group by floor(time/3600)
order by hour_bucket;