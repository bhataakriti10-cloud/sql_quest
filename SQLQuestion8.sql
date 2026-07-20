10- which city took least number of days to reach its 500th transaction after the first transaction in that city

select top 1 datediff(day,min_trans,transaction_date) as difference, city from
(select city, transaction_id, transaction_date, rn, min_trans from 
(select city, transaction_id, transaction_date, ROW_NUMBER() over(partition by city order by transaction_date) as rn, 
min(transaction_date) over(partition by city) as min_trans
from credit_card_transactions) a
where rn=500)b
order by difference asc