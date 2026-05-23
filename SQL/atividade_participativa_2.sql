## 1 - Crie uma consulta que retorne o percentual vendido por categoria.
## 2 - Crie uma consulta que retorne o percentual faturado por loja.

use sakila;

## 1) Crie uma consulta que retorne o percentual vendido por categoria.


create or replace view total_por_categoria as (

select 
category.name as categoria,
sum(amount) as total_por_cate
from
	category
		inner join film_category on category.category_id = film_category.category_id
        inner join film on film_category.film_id = film.film_id
        inner join inventory on film.film_id = inventory.inventory_id
        inner join rental on inventory.inventory_id = rental.rental_id
        inner join payment on rental.rental_id = payment.payment_id
group by 
		categoria
);

create or replace view total_categoria as (
select
sum(total_por_cate) as total
from total_por_categoria
);

select 
	categoria,
	concat(round((total_por_cate/total) * 100,2), '%') as percentual
    from 
    total_por_categoria, total_categoria;


        
## 2) Crie uma consulta que retorne o percentual faturado por loja.




create or replace view total_loja as (
select
store.store_id as loja,
sum(amount) as total_por_loja
from
	store
    inner join customer on store.store_id = customer.store_id
    inner join payment on customer.customer_id = payment.customer_id
group by
	loja
);


create or replace view total_sakila as (

select
sum(total_por_loja) as total
from total_loja

);

select
loja,
 concat(round((total_por_loja/total) * 100,2), '%') as percentual
from 
total_loja,total_sakila;


    
    