-- Xoá database cũ 
drop database if exists librarydb;

create database librarydb;
use librarydb;

create table book (
    bookid char(5) primary key,
    title varchar(200) not null,
    quantity int check (quantity >= 0),
    rentalprice decimal(10,2) default 5000.00
);

alter table book
add entrydate date;

create table borrow_books (
    borrowid int auto_increment primary key,
    bookid char(5),
    borrowdate date default (current_date), 
    foreign key (bookid) references book(bookid)
);