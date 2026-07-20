--3- write a query to print the transaction details(all columns from the table) for each card type when
--it reaches a cumulative of 1000000 total spends(We should have 4 rows in the o/p one for each card type)

select * from 
(select *,row_number() over(partition by card_type order by transaction_id) as rn from 
(
select *, sum(cast(amount as bigint)) over(partition by card_type order by transaction_id) as sum_amount 
from dbo.credit_card_transactions

) a
where sum_amount>=1000000) b
where rn=1