create table book (
masach char(5) primary key,
tensach varchar(200) not null,
soluong int check (soluong >= 0),
giathue decimal(10, 2) default 5000
);

alter table book
add ngaynhap date;

create table borrow_books (
mamuon int auto_increment primary key, 
masach char(5),
ngaymuon date default (current_date), 
foreign key (masach) references book(masach)
);