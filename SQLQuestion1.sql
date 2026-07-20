--1- write a query to print top 5 cities with highest spends and their percentage contribution of total credit card spends

with table1 as
(select city, sum(amount) as total_sum from dbo.credit_card_transactions
group by city
)

, table2 as 
(select sum(cast(amount as bigint)) as combined_sum from dbo.credit_card_transactions)

select top 5 a.city,a.total_sum,b.combined_sum, round(total_sum*1.0/combined_sum * 100,2) as perc_contri 
from table1 a
join table2 b
on 1=1
order by total_sum desc;