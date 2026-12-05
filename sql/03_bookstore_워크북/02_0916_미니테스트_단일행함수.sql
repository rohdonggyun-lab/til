CREATE DATABASE IF NOT EXISTS bookstore;
USE bookstore;
 
CREATE TABLE book_order (
    order_id       VARCHAR(10) PRIMARY KEY,
    book_id        VARCHAR(10),
    customer_name  VARCHAR(30),
    qty            INT,
    order_date     DATE,
    request_date   DATE,
    ship_date      DATE,
    FOREIGN KEY (book_id) REFERENCES book(book_id)
);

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

 -- book_order 테이블 삽입된 데이터 확인
 select*from book_order;
 select*from book where book_id='bk001';

 -- 문제 1번
select title, concat(left(title, 6), '...') as 미리보기
from book;

 -- 문제 2번
 select book_id, concat(left(book_id, 2), '-', right(book_id, 3)) as 도서코드_신규
 from book;
 
  -- 문제 3번
select author, concat(left(author, 1), repeat('*', char_length(author)-1)) as 저자_마스킹
from book;



-- 문제 4번
select truncate(price*(1-discount_rate/100), -2) as 실판매가
 from book;
 
 
 -- 문제 5번
 select title 도서명, stock 재고수량, 
 case 
	when stock<5 then '품절임박'
    when 30 <= stock then '충분'
    else '보통'
 end as 재고등급
 from book
 order by stock asc;
 
 
 
 -- 문제 6번
 select category 분야, title 도서명, price 정가,
case 
	when price < 15000 then '저가'
	when price > 25000 then '중가'
    else '고가'
end as 가격대
from book
order by category asc, price desc;



-- 문제 7번
select title 도서명, pub_date 출간일, 
	quarter(pub_date) as '분기', 
    monthname(pub_date) as '출간 월의 영문명',
    case weekday(pub_date)
		when 0 then '월요일'
		when 1 then '화요일'
        when 2 then '수요일'
        when 3 then '목요일'
        when 4 then '금요일'
        when 5 then '토요일'
        else '일요일'
        end 출간요일
from book;
 
 
 -- 문제 8번
 select title 도서명, pub_date 출간일, 
	datediff(now(), pub_date) as 경과일수
 from book
 where datediff(now(), pub_date) >= 1000
 order by 경과일수 desc;
 
 
 -- 문제 9번
 select title 도서명, pub_date 출간일, 
	adddate(pub_date, 1000) as '출간1000일_기념일'
from book
order by pub_date asc;

-- 문제 10번
select
 