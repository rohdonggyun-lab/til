CREATE DATABASE IF NOT EXISTS bookstore;
USE bookstore;
 
CREATE TABLE book (
    book_id        VARCHAR(10)  PRIMARY KEY,
    title          VARCHAR(100) NOT NULL,
    category       VARCHAR(20),
    author         VARCHAR(30),
    price          INT,
    stock          INT,
    discount_rate  INT,
    pub_date       DATE,
    publisher      VARCHAR(30)
);

-- 문제 1번
select * from book;

-- 문제 2번
select title 도서명, author 저자명, price 판매가
from book;

 -- 문제 3번
 select title 도서명, price 정가, discount_rate 할인율, round(price * (1-discount_rate/100)) 할인가
 from book;

 -- 문제 4번
 select title 도서명, author 저자, price 정가
 from book
 where price >= 20000;
 
  -- 문제 5번
  select *
  from book
  where category = 'it';

 -- 문제 6번
select title 도서명, publisher 출판사
from  book
where publisher != '비즈니스북스';

 -- 문제 7번
select title 도서명, stock 재고수량
from book
where stock <10 ;
