create database fraud_detection;
use fraud_detection;
create table booking(
	booking_id int primary key,
    user_id int,
    status varchar(20)
);
select user_id, count(*) as total_booking, count(case when status ='Cancelled' then 1 end) as cancelled_booking
from booking
group by user_id
having total_booking >= 10 and cancelled_booking > 5;  