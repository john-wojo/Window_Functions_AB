#Over Clause + Partition By

select *
from customers c
join customer_orders co
	on c.customer_id = co.customer_id;
 
#Example of using over() window function
select c.customer_id,
	   c.first_name,
       co.order_total,
       max(order_total) over() as max_order_total
from customers c
join customer_orders co
	on c.customer_id = co.customer_id;
    
    
#Example of using over and partition by window functions
select c.customer_id,
	   c.first_name,
       co.order_total,
       max(order_total) over(partition by customer_id) as max_order_total
from customers c 
join customer_orders co
	on c.customer_id = co.customer_id;