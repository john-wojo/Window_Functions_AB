#Row Number

select c.customer_id,
	   c.first_name,
       co.order_total,
       max(order_total) over(partition by customer_id) as max_order_total
from customers c 
join customer_orders co
	on c.customer_id = co.customer_id;
    
    
select c.customer_id,
	   c.first_name,
       co.order_total,
       row_number() over(partition by customer_id order by order_total desc)
from customers c 
join customer_orders co
	on c.customer_id = co.customer_id;
    
#Example of using window functions to label each customers orders (commented out line, limits to each customers first two orders)
select *
from (
		select c.customer_id,
			   c.first_name,
               co.order_total,
               row_number() over(partition by customer_id order by order_total desc) as row_num
		from customers c 
        join customer_orders co
			on c.customer_id = co.customer_id
) as row_table;
#where row_num < 3;