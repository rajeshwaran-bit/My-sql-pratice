

use moviebooking

create table customerdetails(
customer_id int primary key,
customer_name varchar(30),
city varchar(20),
age int
)
create table moviesdetails(
movie_id int primary key,
movie_name varchar (30),
language varchar (30),
ticket_price decimal (10,2)
)

create table bookingdetails(
booking_id int primary key,
customer_id int,
movie_id int,
no_of_ticket int ,
foreign key (customer_id)  references customerdetails (customer_id),
foreign key (movie_id) references moviesdetails (movie_id)
)


 
 insert into  customerdetails values (101,"arun","madurai",23),
 (102,"akil","chennai",25),
 (103,"yaseen","kovai",22),
 (104,"kalai","trichy",27),
 (105,"prawin","salem",28),
 (106,"vishwa","ramnad",21),
 (107,"abi","chennai",22),
 (108,"mani","chennai",21)

insert into moviesdetails values (01,"om","tamil",120),
(02,"tenet","english",200),
(03,"jawan","hindi",180),
(04,"pushpa","telungu",120),
(05,"lokah","malaiyalam",100)


insert into bookingdetails values (1,101,02,3),
(2,107,01,4),
(3,108,03,2),
(4,106,04,4),
(5,105,04,2),
(6,102,03,2),
(7,103,02,1),
(8,104,05,3)


select * from customerdetails
select * from moviesdetails
select * from bookingdetails

select b.booking_id, c.customer_name,c.city, m.movie_name,m.language,b.no_of_ticket from bookingdetails b
join customerdetails c on b.customer_id = c.customer_id
join moviesdetails m on b.movie_id = m.movie_id

select b.booking_id, c.customer_name, c.city,m.movie_name,m.language,b.no_of_ticket from customerdetails c
left join bookingdetails b on c.customer_id = b.customer_id
left join moviesdetails m on b.movie_id = m.movie_id

select b.booking_id, c.customer_name, c.city, m.movie_name,m.language,b.no_of_ticket from customerdetails c
right join bookingdetails b on c.customer_id = b.customer_id
right join moviesdetails m on b.movie_id =m.movie_id


select b.booking_id, c.customer_name, c.city,m.movie_name,m.language,b.no_of_ticket from customerdetails c
left join bookingdetails b on c.customer_id = b.customer_id
left join moviesdetails m on b.movie_id = m.movie_id
union
select b.booking_id, c.customer_name, c.city, m.movie_name,m.language,b.no_of_ticket from customerdetails c
right join bookingdetails b on c.customer_id = b.customer_id
right join moviesdetails m on b.movie_id =m.movie_id

select c.customer_name, sum(b.no_of_ticket) as totaltickets from customerdetails c
join bookingdetails b on c.customer_id = b.customer_id
group by c.customer_name

select c.customer_name, sum(b.no_of_ticket * m.ticket_price) as totalamount from bookingdetails b
join customerdetails c on b.customer_id = c.customer_id
join moviesdetails m on b.movie_id  = m.movie_id
group by c.customer_name 

select c.customer_name, sum(b.no_of_ticket * m.ticket_price) as totalamount from bookingdetails b
join customerdetails c on b.customer_id = c.customer_id
join moviesdetails m on b.movie_id  = m.movie_id
group by c.customer_name 
order by  totalamount desc  limit 1

select c.customer_name, count(b.booking_id) as totalbookings from customerdetails c
join bookingdetails b on c.customer_id = b.customer_id
group by c.customer_name
