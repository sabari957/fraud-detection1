select 
case when v14 < -5 and v12 < -5 and v4 > 3 then 'Caught by Rule'
else 'Missed by Rule' end as rule_status,
count(*) as fraud_count,
round(sum(amount),2) as total_txns from transactions
group by case when v14 < -5 and v12 < -5 and v4 > 3 then 'Caught by Rule'
else 'Missed by Rule' end
order by fraud_count;