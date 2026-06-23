select 
case when class = 1 then 'Fraud' else 'Legit'
end  as Transaction_Type,
count(*) as Total_Trans,
round(100.0*count(*)/sum(count(*)) over(),4) as Percent,
round(avg(amount),2) as Avg_Amount,
max(amount) as Max_Amount
from transactions
group by class
order by class desc;