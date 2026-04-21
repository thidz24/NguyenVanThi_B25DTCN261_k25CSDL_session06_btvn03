create database driver_matching;
use driver_matching;
create table driver_matching(
	driver_id int auto_increment primary key,
	trust_core decimal(2,2) not null default 80 check(trust_core between 0 and 100),
    distance_km decimal(4,2) check(distance_km >= 0),
    driver_name varchar(100) not null,
    status ENUM('AVAILABLE','BUSY','OFFLINE','LOCKED')
);
select driver_id, driver_core, distance_km, status, strust_core
from driver_matching
where status = 'AVAILABLE' and strust_core >= 80
order by distance_km ASC, strust_core DESC;\