select g.geo, sum(amount), avg(Amount), sum(amount)
from sales s
join geo g on s.GeoID = g.GeoID
group by g.Geo;

select pr.category, p.team, sum(boxes), sum(amount)
from sales s
join people p on p.spid = s.spid
join products pr on pr.pid = s.pid
group by pr.Category, p.Team;

select pr.product, sum(s.amount) as 'Total Amount'
from sales s
join products pr on pr.PID = s.PID
group by Product
order by 'Total Amount' desc
limit 10;