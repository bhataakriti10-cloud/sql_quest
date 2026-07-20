with table1 as
(select *,datepart(weekday,transaction_date) as day_week from dbo.credit_card_transactions
where datepart(weekday,transaction_date) in (1,7))

,table2 as
(select city, sum(amount) as sum_amount from table1
group by city)

,table3 as
(select city, count(transaction_date) as count_trans from table1
group by city)

select top 1 a.city,sum_amount,b.count_trans, sum_amount/count_trans as ratio from table2 a
join table3 b
on a.city=b.city
order by ratio desc
