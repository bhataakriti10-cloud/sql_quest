--2- write a query to print highest spend month and amount spent in that month for each card type

with table1 as
(select datepart(year,transaction_date) as year, datepart(month,transaction_date) as month, sum(amount) as sum_amount, card_type
from dbo.credit_card_transactions
group by datepart(year,transaction_date), datepart(month,transaction_date), card_type)

,table2 as
(select card_type, year, month, sum_amount, row_number() over(partition by card_type order by sum_amount desc) as rn from table1)

select * from table2
where rn=1