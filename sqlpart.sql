create database ecommerce_project;
use ecommerce_project;
create table superstore (
                          ship_mode varchar(50),
                          segment varchar(50),
                          country varchar(50),
                          city varchar(50),
                          state varchar(50),
                          postal_code int,
                          region varchar(50),
                          category varchar(50),
                          sub_category varchar(50),
                          sales decimal(10,2),
                          quantity int,
                          discount decimal(10,2),
                          profit decimal(10,4)
                          );

select * from superstore limit 10;
select count(*) as total_rows from superstore ;
select sum(sales) as total_sales from superstore;
select count(*)  from superstore ;
select * from superstore limit 5;
desc superstore;
select sum(profit) as total_profit from superstore ;
select SUM(quantity) as products_sold from superstore;
select avg(discount) from superstore;
select category,sum(sales) as total_sales from superstore  group by category order by total_sales desc  limit 1;
select state,sum(sales) as total_sales from superstore  group by state order by total_sales desc limit 3;
select category,count(quantity) as total_sold from superstore group by category order by total_sold limit 1;
select state,sum(sales) as total_sales from superstore  group by state having total_sales>100000;
select state,sum(profit) as total_sales from superstore  group by state having total_sales<0;
select city,sum(sales) as total_sales from superstore  group by city order by total_sales desc ;
select category,avg(discount) as avg_disc from superstore  group by category  ;
select * from  superstore  where region ="west" ;
select * from superstore where category = "technology";
select * from superstore ;
select * from superstore where profit < 0;
select * from superstore where discount > 0.30;
select * from superstore where region = "west" and  profit < 0 and category = "technology" ;
select state,sum(profit) as total_profit from superstore group by state  having sum(profit) >10000 and sum(sales) >100000 order by total_profit desc limit 3;
select category,sum(profit) as profits_zone from superstore group by category order by profits_zone asc; 
select state,avg(profit) as profits_zone from superstore group by state order by profits_zone desc;
select count(*) as total_orders  from superstore where discount > 0.20 ; 
select category,avg(profit) as avg_profit from superstore group by category having sum(quantity) > 10000 order by avg_profit desc limit 1 ;
use ecommerce_project;
 SELECT distinct region from superstore ; 
 SELECT distinct segment from superstore ;
 SELECT distinct state from superstore ;
 SELECT count(distinct state ) as total_states   from superstore ;
 select category,profit, case 
                             when profit >1000 then 'high'
                             when profit>=0 then 'medium'
                             when profit<0 then 'loss'
                             end as profit_status
from superstore ;
select category,discount , case 
                       when discount >0.30 then 'high'
                       when discount <=0.30 and discount >0.10 then 'medium'
                       else 'low discount' 
                       end as discount_status 
                       from superstore ;
select category,discount , case 
                       when discount >0.30 then 'high'
                       when discount <=0.30 and discount >=0.10 then 'medium'
                       else 'low discount' 
                       end as discount_status 
                       from superstore ;
SELECT category,CASE 
        WHEN profit >= 1000 THEN 'high'
        WHEN profit < 1000 AND profit >= 10 THEN 'low'
        ELSE 'loss'
        END AS profit_status,
    COUNT(*) AS no_of_order FROM superstore
GROUP BY category, profit_status; 
SELECT CASE 
        WHEN profit >= 1000 THEN 'high'
        WHEN profit < 1000 AND profit >= 10 THEN 'low'
        ELSE 'loss'
    END AS profit_status,
    COUNT(*) AS no_of_orders FROM superstore
GROUP BY profit_status;
select category,case 
                     when discount >=0.30 then 'high'
                     when discount<0.30 and discount >=0.10 then 'medium'
                     else 'low'
                     end as discount_status ,
                     count( * )  as discount_st from superstore 
                     group by category,discount_status ;
select state,case 
         when sum(sales)>= 200000 then 'excellent'
            when sum(sales) < 200000  and sum(sales) >=100000 then 'excellent'
            else 'need improvement'
            end as profit_state
            from superstore
            group by state;
select region,sum(sales) as total_sales ,sum(profit) as total_profit ,case 
                when sum(profit) >=80000 then 'excellent'
                when sum(profit)<80000 and sum(profit) >40000 then 'average'
                else  'poor'
                end as profit_status
                from superstore 
               group by region;

            
         
                     
                     
                     
                     
                     
                     


						   
                       












                          