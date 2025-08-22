select s.SaleDate, s.Amount, s.SPID, p.SPID, p.Salesperson
from sales s
join people p on p.SPID = s.SPID;

select s.Saledate, s.Amount, s.SPID, pr.Product
from sales s
left join products pr on pr.PID = s.PID;

select  p.Salesperson, p.team, pr.Product, s.SaleDate, s.SPID
from sales s
join people p on p.SPID = s.SPID
join products pr on pr.PID = s.PID
where amount < 500
and p.Team = '';

select s.SaleDate, s.Amount, pr.product, p.salesperson,p.team
from sales s
join people p on p.SPID = s.SPID
join products pr on pr.PID = s.PID
join geo g on g.GeoID = s.GeoID
where s.Amount < 500
and p.Team =''
and g.Geo in('New Zealand' , 'India')
order by SaleDate;