use bookstore;

-- 문제 1번
select title as 도서명, price as 정가
from book
where price > (select avg(price) from book)
order by price desc;

-- 문제 2번
select title 도서명
	,price 정가
from book
where price >= all (select price from book);
select title 도서명
	,price 정가
from book
where price = (select max(price) from book);

-- 문제 3번
select title 도서명
	,stock 재고수량
from book
where stock <= all (select stock from book);

-- 문제 4번
select title 도서명
	,price 정가
from book
where price > (select price from book where book_id = 'bk001')
order by price desc;


-- 문제 5번
select book_id 도서코드
	,title 도서명
from book
where book_id in (select book_id from book_order);

-- 문제 6번
select book_id 도서코드
	,title 도서명
from book
where book_id not in (select book_id from book_order);

-- 문제 7번
select order_id 주문번호
	,customer_name 고객명
    ,qty 수량
from book_order
where customer_name in (select customer_name from customer where grade = 'VIP');    


-- 문제 8번
select customer_id 고객코드
	,customer_name 고객명
from customer
where customer_name not in (select customer_name from book_order);

-- 문제 9번
select book_id 도서코드
	,title 도서명
from book
where book_id in (select book_id from book_order where ship_date-request_date >= 3)
order by book.book_id asc;
select book.book_id 도서코드
	,title 도서명
from book
inner join book_order
on book.book_id = book_order.book_id
where datediff(ship_date, request_date) >= 3
order by book.book_id;

-- 문제 10번
select book_id 도서코드
	,title 도서명
from book
where book_id in	(select book_id 
	from book_order 
	group by book_id
	having sum(qty) >= 5)
;

-- 문제 11번
select title 도서명
	,category 분야
    ,price 정가
from book
where price > any (select price from book where category='에세이')
order by price desc;


-- 문제 12번
select title 도서명
	,category 분야
    ,price 정가
from book
where price > all (select price from book where category='에세이')
order by price desc;

-- 문제 13번
select title 도서명
	,category 분야
    ,stock 재고수량
from book
where stock < all (select stock from book where category = 'IT')
order by stock asc;

-- 문제 14번 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!EXISTS로 풀어야함!
-- 요구사항 : customer 테이블에서 book_order에 주문 기록이 존재하는 고객의 고객코드, 고객명을 EXISTS를 사용하여 조회하시오.
select customer_id 코객코드
	,customer_name 고객명
from customer c
where exists (select 1 from book_order o where c.customer_name = o.customer_name);


-- 문제 15번 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
-- 요구사항 : customer 테이블에서 book_order에 주문 기록이 없는 고객의 고객코드, 고객명을 NOT EXISTS를 사용하여 조회하시오.
select customer_id 고객코드
	,customer_name 고객명
from customer
where customer_name not in (select customer_name from book_order);
select customer_id 고객코드
	,customer_name 고객명
from customer c
where not exists (select 1 from book_order o where c.customer_name = o.customer_name);

-- 문제 16번 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
-- 요구사항 : book 테이블에서 book_order에 주문 기록이 존재하는 도서의 도서코드, 도서명을 EXISTS를 사용하여 도서코드 순으로 조회하시오.
select book_id 도서코드
	,title 도서명
from book b
where exists (select 1 from book_order o where b.book_id = o.book_id);


-- 문제 17번
-- 요구사항 : book 테이블에서 book_order에 주문 기록이 전혀 없는 도서의 도서코드, 도서명을 NOT EXISTS를 사용하여 도서코드 순으로 조회하시오.
select book_id 도서코드
	,title 도서명
from book b
where not exists (select 1 from book_order o where b.book_id = o.book_id);


-- 문제 18번 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
-- 요구사항 : book 테이블에서 각 도서의 정가가 자신이 속한 분야(category)의 평균 정가보다 비싼 도서의 도서명, 분야, 정가를 분야, 정가 내림차순으로 조회하시오.
select title 도서명
	,category 분야
    ,price 정가
from book b1
where price > (select avg(price) from book b2 where b1.category = b2.category)
order by b1.category, b1.price;
-- 조인에 select 넣어서 해보기
SELECT b.title, b.category , b.price
FROM book b
JOIN
(SELECT  category, AVG(price) 평균정가
FROM book
GROUP BY category) c  ON b.category = c.category
WHERE b.price > 평균정가 order by b.category, b.price desc;


-- 문제 19번
-- 요구사항 : book 테이블에서 각 도서의 재고수량이 자신이 속한 분야의 최소 재고수량과 같은 도서의 도서명, 분야, 재고수량을 분야 순으로 조회하시오.
select title 도서명
	,category 분야
    ,stock 재고수량
from book b
where stock = (select min(stock) from book where category = b.category)
order by category;

-- 문제 20번
-- 요구사항 : book 테이블의 모든 도서에 대해 도서명, 정가와 함께 전체평균가, 그리고 (정가-전체평균가)인 평균과의차이를 함께 조회하고, 차이가 큰 순서로 정렬하시오.
select title 도서명
	,price 정가
    ,round((select avg(price) from book)) 전체평균가
    ,price-round((select avg(price) from book)) 평균과의차이
from book
order by 4 desc;

-- 문제 21번
-- 요구사항 : book 테이블의 모든 도서에 대해 도서명과 함께, 해당 도서의 book_order상 총주문수량(qty 합계, 주문이 없으면 0)을 조회하고, 총주문수량이 많은 순서로 정렬하시오.
select title 도서명
	,ifnull((select sum(qty) from book_order o where o.book_id = b.book_id), 0) 총주문수량
from book b
order by 2 desc;



-- 문제 22번 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 다시 풀기
-- 요구사항 : customer 테이블의 모든 고객에 대해 고객명, 등급과 함께 해당 고객의 총결제금액(수량×정가×(1-할인율/100)의 합, 주문이 없으면 0, 반올림)을 조회하고, 총결제금액이 큰 순서로 정렬하시오.
select c.customer_name 고객명
	,c.grade 등급
    ,ifnull(총결제금액, 0) 총결제금액
from customer c
LEFT join (
	select o.customer_name, round(sum(o.qty*b.price*round((1-b.discount_rate/100)))) 총결제금액  -- 할인적용안됨
	from book_order o
	inner join book b on b.book_id=o.book_id
    group by o.customer_name
	) as t
on c.customer_name = t.customer_name
order by 3 desc;
-- 총결제금액 구할 때 book과 book_order가 필요

desc customer;

-- 문제 23번
-- 문제 24번
-- 문제 25번
-- 문제 26번
-- 문제 27번
-- 문제 28번
-- 문제 29번
-- 문제 30번




