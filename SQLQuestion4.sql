--5- write a query to print 3 columns:  city, highest_expense_type , lowest_expense_type (example format : Delhi , bills, Fuel)

select city, max(case when rn1=1 then exp_type else null end) as highest_expense_type,
max(case when rn2=1 then exp_type else null end) as lowest_expense_type
from
(select city, exp_type, sum_amount, row_number() over(partition by city order by sum_amount desc) as rn1,
row_number() over(partition by city order by sum_amount asc) as rn2
from
(select city, exp_type, sum(amount) as sum_amount from dbo.credit_card_transactions
group by city, exp_type) a)b
group by city

