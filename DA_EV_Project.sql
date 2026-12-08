create database ev_project;

-- =====================================================
-- EV Sales & Market Analysis : SQL Tasks (MySQL 8+)
-- Tables (loaded from the notebook): vehicles, locations
-- 1 row in vehicles = 1 registered EV = 1 sale
-- =====================================================

USE ev_project;

-- 1. Calculate total EV sales

select count(*) as total_ev_sales
from vehicles;

-- 2. Find top-selling EV manufacturers

select make,count(*) as total_sales
from vehicles 
group by make 
order by total_sales desc 
limit 10;


-- 3. Calculate average vehicle price 

select round(avg(base_msrp),2) as avg_price,
count(base_msrp) as vehicles_with_price
from vehicles 
where base_msrp is not null;

-- 4. Analyze EV sales by state

select l.state ,count(*)as total_sales 
from vehicles v
join locations l on v.postal_code = l.postal_code
group by l.state 
order by total_sales desc;

-- 5. Battery capacity by manufacturer
-- Dataset has no battery column, so electric range is used as a proxy

select make ,round(avg(electric_range),1)as avg_range_miles,
max(electric_range) as max_range_miles
from vehicles 
where electric_range is not null 
group by make 
having count(*) >= 100 
order by avg_range_miles desc;

-- 6. Calculate average driving range (overall and by EV type)

select ev_type_short, round(avg(electric_range),1)as avg_range_miles 
from vehicles 
where electric_range is not null 
group by ev_type_short;

-- 7. Rank manufacturers by sales

select make,count(*)as total_sales,rank()over (order by count(*) desc) as sales_rank
from vehicles
group by make;

-- 8. Analyze vehicle type distribution

SELECT ev_type_short,
       COUNT(*) AS total_sales,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM vehicles), 2) AS percentage
FROM vehicles
GROUP BY ev_type_short;

-- 9. Find yearly sales trends.

select model_year,count(*) as total_sales,
count(*) - lag(count(*)) over (order by model_year) as change_from_prev_year
from vehicles
group by model_year
order by model_year;

-- 10. Identify top-performing regions

select l.county, l.state, count(*) as total_sales 
from vehicles v
join locations l on v.postal_code = l.postal_code 
group by l.county,l.state 
order by total_sales desc 
limit 10;


