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


USE bookstore;
 
INSERT INTO book_order VALUES
('O011','BK006','서준호',2,'2025-08-14','2025-08-18','2025-08-19'),
('O012','BK009','한소연',1,'2025-08-15','2025-08-19','2025-08-20'),
('O013','BK001','김도윤',3,'2025-08-16','2025-08-20','2025-08-21'),
('O014','BK010','박지훈',2,'2025-08-17','2025-08-21','2025-08-27'),
('O015','BK003','정하늘',1,'2025-08-18','2025-08-22','2025-08-23'),
('O016','BK006','이수민',4,'2025-08-19','2025-08-23','2025-08-24');


-- 문제 1번
select count(*) 전체도서수
from book;

-- 문제 2번
select distinct category 분야수
from book;

-- 문제 3번
select category
	,count(*)  it도서수
from book
where category = 'IT'
group by category;

-- 문제 4번
select sum(stock) 재고수량합계
from book;


-- 문제 5번
select sum(stock) 재고부족합계
from book
where stock<10;

-- 문제 6번
select round(avg(price)) 평균정가
from book;

-- 문제 7번
select 
	max(price) 최고가
    ,min(price) 최저가
from book;

-- 문제 8번
select sum(price*stock) as 자산재고총액
from book;

-- 문제 9번 
select category 분야
	,count(stock) 도서수
from book
group by category
order by count(stock) desc;

-- 문제 10번
select category 분야
	,round(avg(price)) 평균정가
from book
group by category
order by round(avg(price)) desc;

-- 문제 11번
select category as 분야
	,sum(stock) as 재고합계
from book
group by category
order by sum(stock) desc;

-- 문제 12번
select category
	,max(price)-min(price) 가격차이
from book
group by category
order by max(price)-min(price) desc;

-- 문제 13번 
select publisher 출판사
	,count(stock) 출간도서수
from book
group by publisher
having count(stock)>=2
order by count(stock) desc;

-- 문제 14번
select category 분야
	,round(avg(price)) 평균단가
from book
group by category
having avg(price)>=18000;

-- 문제 15번 
select category 분야
	,round(avg(stock)) 평균재고
from book
where stock >= 5
group by category
having avg(stock)>=20
order by category;


-- 문제 16번
select category 분야
	,count(*) 도서수
from book
group by category
having count(*)=1;

-- 문제 17번
select
case
	when price<15000 then '저가'
    when price<=25000 then '중가'
    else '고가'
    end 가격대
    ,count(stock) 도서수
    ,round(avg(stock)) 평균재고
from book
group by 
case
	when price<15000 then '저가'
    when price<=25000 then '중가'
    else '고가'
    end;


-- 문제 18번
select count(order_id) 전체주문건수
	,sum(qty) 총주문수량
from book_order;

-- 문제 19번
select book_id 도서코드
	,count(book_id)주문건수
	,sum(qty)총주문량
from book_order
group by book_id
having count(book_id)>=2
order by sum(qty) desc;

-- 문제 20번
select customer_name 고객명
	,count(book_id) 주문건수
    ,round(avg(ship_date-order_date)) 평균배송소요일
from book_order
group by customer_name
having round(avg(ship_date-order_date))>5
order by round(avg(ship_date-order_date)) desc;








-- 문제 6번
select round(avg(price)) 평균정가
from book;

-- 문제 7번
select 
	max(price) 최고가
    ,min(price) 최저가
from book;

-- 문제 18번
select count(order_id) 전체주문건수
	,sum(qty) 총주문수량
from book_order;




select *
from book_order
