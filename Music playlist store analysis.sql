--1. Who is the senior most emp based on the job title?
select *
from employee
order by levels desc
limit 1


--2. Which country has the most invoice
select billing_country, count(total) as no_of_invoice
from invoice
group by billing_country
order by no_of_invoice desc
limit 1


--3. What are the top 3 values of total invoce
select total 
from invoice
order by total desc
limit 3


--4. Which city has the best customer? we would like to through a promotional music festival in the city we make the most money
--so write a query that return one city that has the higest sum of invoice total. Return both city name and sum of invoice totals
select billing_city, sum(total) as s_t
from invoice
group by billing_city
order by s_t desc
limit 1


--5. Who is best customer? The customer who has spend the most money will be declared the best customer. 
--Write a query that return the person who has spend the most money
select c.customer_id,c.first_name,c.last_name,sum(i.total) as total_sum
from customer c
join invoice i
on c.customer_id=i.customer_id
group by c.customer_id,c.first_name,c.last_name
order by total_sum desc
limit 1


--6. Write a query to return email,first name,last name and genre of all rock music.Return your list ordered alphabatalically 
--by email starting with A
select email,first_name,last_name
from customer c
join invoice i on c.customer_id=i.customer_id
join invoice_line il on i.invoice_id=il.invoice_id
where c.email like 'a%' and track_id in(
	select track_id
	from track t
	join genre g
	on t.genre_id=g.genre_id
)
order by c.email asc

--OR

select c.email,c.first_name,c.last_name
from customer c
join invoice i on c.customer_id=i.customer_id
join invoice_line il on i.invoice_id=il.invoice_id
join track t on il.track_id=t.track_id
join genre g on t.genre_id=g.genre_id
where c.email like 'a%'
order by c.email asc


--7. Invite artist who have written the most rock musin in our dataset.Write a quert return artist name and total track count
-- of the top 10 rock band
select ar.artist_id, ar.name, count(t.track_id) as t_c
from track t
join album al on t.album_id=al.album_id
join artist ar on al.artist_id=ar.artist_id
join genre g on t.genre_id=g.genre_id
where g.name='Rock'
group by  ar.artist_id,ar.name
order by t_c desc
limit 10


--8. Return all the track name that have song length longer then the avg long length. Reteun name and millisecond for each track.
--order by the song length 	withe the longest song listed first
select name,milliseconds
from track 
where milliseconds>(
	select avg(milliseconds) from track
)
order by milliseconds desc


--9.Find how much amount spend by each customers on artist. Write query that return customer name, artist name,total spend
with best_selling_artist as
(
	select concat(c.first_name,'',c.last_name)as customer_name, ar.name as artist_name, 
	sum(il.unit_price * il.quantity) as total_spend
	from customer c
	join invoice i on c.customer_id=i.customer_id
	join invoice_line il on i.invoice_id=il.invoice_id
	join track t on il.track_id=t.track_id
	join album al on t.album_id=al.album_id
	join artist ar on al.artist_id=ar.artist_id
	group by customer_name,artist_name
	order by total_spend desc

)

select * 
from best_selling_artist
