#Rank and Dense_Rank

#Example of using rank to look at who is highest paid in each department
#Query will return a rank of 1 for all without order by statement
select *,
	   rank() over(partition by department order by salary desc)
from employees;

#Example of only returning the top 3 earning employees per department
#Rank() skips rank numbers if there are ties 1, 2, 2, 4
select *
from (
		select *,
			   rank() over(partition by department order by salary desc) as rank_row
		from employees
) as ranked
where rank_row < 3;

#Example of dense_rank()
#Does not skip over rank numbers like rank() does 1, 2, 2, 3
select *
from (
		select *,
			   dense_rank() over(partition by department order by salary desc) as rank_row
		from employees
) as ranked
where rank_row < 5;

#Example showing the difference between using rank and dense rank
select *
from (
		select *,
			   rank() over(partition by department order by salary desc) as rank_row,
			   dense_rank() over(partition by department order by salary desc) as dense_rank_row
		from employees
) as ranked;