USE bookstore;
 
CREATE TABLE customer (
  customer_id   VARCHAR(10) PRIMARY KEY,
  customer_name VARCHAR(50),
  grade         VARCHAR(10),   -- 'VIP' 또는 '일반'
  join_date     DATE
);
 
-- customer.csv (12명, 전체 컬럼)를 Table Data Import Wizard로 가져오세요.
-- 또는 아래처럼 INSERT문으로 직접 입력해도 됩니다.
INSERT INTO customer VALUES
('C01','김도윤','VIP','2024-01-15'),
('C02','이수민','일반','2024-03-22'),
('C03','박지훈','VIP','2023-11-05'),
('C04','최유진','일반','2024-05-10'),
('C05','정하늘','일반','2024-02-18'),
('C06','한소연','VIP','2023-09-30'),
('C07','오세훈','일반','2024-06-01'),
('C08','강민재','일반','2024-04-14'),
('C09','윤아름','VIP','2024-07-20'),
('C10','서준호','일반','2024-08-02'),
('C11','이하늘','일반','2024-08-15'),
('C12','정민준','VIP','2024-08-20');

INSERT INTO book_order VALUES
('O017','BK005','김도윤',1,'2025-08-20','2025-08-24','2025-08-23'),
('O018','BK013','이수민',2,'2025-08-20','2025-08-24','2025-08-25'),
('O019','BK020','박지훈',1,'2025-08-21','2025-08-25','2025-08-30'),
('O020','BK002','최유진',2,'2025-08-21','2025-08-25','2025-08-26'),
('O021','BK017','정하늘',1,'2025-08-22','2025-08-26','2025-08-26'),
('O022','BK016','한소연',3,'2025-08-22','2025-08-26','2025-08-31'),
('O024','BK006','강민재',2,'2025-08-23','2025-08-27','2025-08-28'),
('O026','BK013','서준호',1,'2025-08-24','2025-08-28','2025-08-31');


commit;



-- 문제 1번
select book_order.order_id 주문번호
	,book_order.customer_name 고객명
    ,book.title 도서명
    ,sum(qty) 수량
from book_order
inner join book
on book_order.book_id = book.book_id
group by book_order.order_id, book_order.customer_name, book.title;

-- 문제 2번
select order_id 주문번호
	,title 도서명
	,customer_name 고객명
    ,price 정가
from book_order
inner join book
on book_order.book_id = book.book_id;

-- 문제 3번
select order_id 주문번호
	,customer_name 고객명
    ,title 도서명
    ,category 분야
    ,qty 몇개
from book_order
inner join book
on book_order.book_id = book.book_id
where category = 'IT';

-- 문제 4번 agrjirgfjaiwregjfiowerjgfaowierjgfiaowergfajwero
select order_id 주문번호
	,title 도서명
    ,qty 수량
    ,qty*price*(round(1-discount_rate/100)) 결제금액    
from book_order
inner join book
on book_order.book_id = book.book_id;

-- 문제 5번 arwieghweiroughawoerighaoiwerg;hawerghaweroghauwerhgauwegf
select order_id 주문번호
	,title 도서명
    ,qty 수량
    ,qty*price*(round(1-discount_rate/100)) 결제금액    
from book_order
inner join book
on book_order.book_id = book.book_id
order by 4 desc;

-- 요구사항 : book_order와 customer를 고객명(customer_name) 기준으로 조인하여 주문번호, 
-- 고객명, 등급(grade), 수량을 조회하시오.
-- 문제 6번
select order_id 주문번호
	,book_order.customer_name 고객명
    ,grade 등급
    ,qty 수량
from book_order
inner join customer
on book_order.customer_name = customer.customer_name;
-- 요구사항 : 6번 결과에서 등급(grade)이 'VIP'인 주문만 조회하시오.
-- 문제 7번
select order_id 주문번호
	,book_order.customer_name 고객명
    ,grade 등급
    ,qty 수량
from book_order
inner join customer
on book_order.customer_name = customer.customer_name
where grade = 'VIP'
order by book_order.customer_name;


-- 문제 8번
select customer_name 고객명
	,grade 등급
    ,title 도서명
    ,category 분야
    ,qty 수량
from 
inner join
on


select * from book;
select * from book_order;


