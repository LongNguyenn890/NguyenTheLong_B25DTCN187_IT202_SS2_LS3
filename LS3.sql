create database order_manager;
use order_manager;

create table CUSTOMERS (
	customerId int primary key auto_increment,
    fullName varchar(100)
);

create table ORDERS (
	orderId int auto_increment primary key,
    dateOrder datetime default (current_timestamp()),
    total decimal(10,2) not null check (total > 0),
    customerId int not null,
    foreign key (customerId) references CUSTOMERS (customerId)
);