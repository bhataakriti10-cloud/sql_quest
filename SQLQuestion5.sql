--6- write a query to find percentage contribution of spends by females for each expense type

select exp_type, round(100.0*sum_amount/total_sum,2) as perc from 
(select exp_type, sum_amount, sum(cast(sum_amount as bigint)) over() as total_sum 
from 
	(select exp_type, sum(amount) as sum_amount 
	from dbo.credit_card_transactions
where gender= 'f'
group by exp_type) a)b