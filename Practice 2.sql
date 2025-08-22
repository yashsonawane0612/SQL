select SaleDate, Amount, Boxes, Amount / Boxes as 'Amount per box' from sales;

select * from sales
where amount > 10000
order by amount desc;

select * from sales
where GeoID ='G1'
order by PID, Amount desc;

select * from sales
where Amount > 10000 and SaleDate >= '2022-01-01';

select SaleDate, Amount from sales
where amount > 10000 and year(SaleDate) = 2022
order by amount desc;

select * from sales
where boxes between 0 and 50
order by boxes asc;

select SaleDate, Amount, boxes, weekday(SaleDate) as 'Day of Week'
from sales
where weekday(SaleDate)  = 4;

select * from people
where team in('Delish' , 'Jucies');

select * from people 
where Salesperson like 'B%';

select * from people
where Salesperson like '%B%';

select SaleDate, Amount,
	case	when amount < 1000 then 'Under 1K'
			when amount < 5000 then 'Under 5K'
            when amount < 10000 then 'Under 10K'
            else '10K or more'
            end as 'Amount Category'
	from sales;