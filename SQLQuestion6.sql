--7- which card and expense type combination saw highest month over month growth in Jan-2014

with table1 as
(select card_type,exp_type,sum(amount) as sum_amount,datepart(month,transaction_date) as month, datepart(year,transaction_date) as year 
from dbo.credit_card_transactions
group by card_type,exp_type, datepart(month,transaction_date),datepart(year,transaction_date))

, table2 as
(select card_type, exp_type, sum_amount,month, year from table1
where month=12 and year=2013)

, table3 as
(select card_type, exp_type,sum_amount, month, year from table1
where month=1 and year=2014)

select top 1 a.card_type, a.exp_type,a.sum_amount [jan_sales],b.sum_amount [dec_sales],a.sum_amount-b.sum_amount as perc from table3 a
join table2 b
on a.card_type=b.card_type and a.exp_type=b.exp_type
order by perc desc;