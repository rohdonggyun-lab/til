USE bookmaru_lab;

-- 문제 1번: 출판사(publisher) 테이블 만들기
-- 테이블 생성
create table publisher
(
pub_id char(3)
,pub_name varchar(30)
,city varchar(20)
);
desc publisher;

-- 문제 2번:출판사 데이터 4건 넣어 보기 (제약조건이 없으면?)
-- 제약조건 없이 데이터 넣기
insert into publisher
values 
('P01', '한빛북스', '서울')
,('P02', '길벗플러스', '서울')
,('P03', '위키출판', '파주')
,('P01', '한빛북스(중복)', '서울');
select * from publisher;

-- 문제 3번: 중복 정리하고 기본키·NOT NULL 지정하기
-- ① pub_name 이 '한빛북스(중복)' 인 행을 삭제
delete from publisher
where pub_name = '한빛북스(중복)';

-- ② pub_id 를 기본키(PRIMARY KEY)로 지정
alter table publisher 
add primary key (pub_id);
desc publisher;

-- ③ pub_name 이 반드시 입력되도록 NOT NULL 로 변경
alter table publisher
modify pub_name varchar(30) not null;
desc publisher;
INSERT INTO publisher VALUES ('P01', '다른출판', '부산');

-- 문제 4번: 도서(book) 테이블 만들기 — 제약조건 종합
-- 제약조건 추가하여 테이블 생성
create table book
(
book_id char(5) primary key
,title varchar(50) not null
,category varchar(20) not null
,price int not null constraint chk_book_price check (price > 0)
,stock int not null default 0 constraint chk_book_stock check (stock >= 0)
,pub_id char(3) 
,constraint fk_book_pub foreign key (pub_id) references publisher(pub_id)
);

-- 제약조건 확인용 조회문
SELECT constraint_name AS constraint_name
     , constraint_type AS constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'bookmaru_lab'
  AND table_name = 'book'
ORDER BY constraint_name;

-- 참고용
desc book;

-- 문제 5번: 고객(customer) 테이블 만들기
-- 테이블 생성
create table customer
(
cust_id char(3) primary key
,cust_name varchar(20) not null
,email varchar(50) 
,grade varchar(10) not null default '일반' 
,mileage int not null default 0
,constraint uq_customer_email unique (email)
,constraint chk_customer_grade check (grade = '일반' or grade = 'VIP')
,constraint chk_customer_mileage check (mileage >= 0) 
);
-- 실행결과
desc customer;

-- 문제 6번: 주문(book_order) 테이블 생성
-- 테이블 생성
create table book_order
(
order_id int primary key auto_increment
,cust_id char(3) not null
,book_id char(5) not null
,qty int not null
,order_date date not null
,constraint fk_order_cust foreign key (cust_id) references customer(cust_id)
,constraint fk_order_book foreign key (book_id) references book(book_id)
,constraint chk_order_qty check (qty >= 1)
);
-- 실형결과
desc book_order;

-- 문제 7번:제약조건 일부러 어겨 보기
-- 데이터 넣기
INSERT INTO book (book_id, title, category, price, stock, pub_id)
VALUES ('BK099', '테스트북', 'IT', -5000, 10, 'P01');
INSERT INTO book (book_id, title, category, price, stock, pub_id)
VALUES ('BK099', '테스트북', 'IT', 5000, 10, 'P99');
INSERT INTO customer (cust_id, cust_name, grade)
VALUES ('C99', '테스트', 'GOLD');
INSERT INTO customer (cust_id) VALUES ('C98');


-- 문제 8번: 고객 테이블에 연락처 컬럼 추가·변경하기
-- ① phone 컬럼을 가변문자형 10자로 추가
alter table customer add column phone varchar(10);
-- ② 하이픈(-)을 포함한 번호를 담을 수 없으므로 phone 을 가변문자형 20자로 변경
alter table customer modify phone varchar(20);
-- ③ 컬럼명을 phone 에서 phone_no 로 변경
alter table customer change phone phone_no varchar(20);
-- ④ phone_no 에 uq_customer_phone 이라는 이름의 UNIQUE 제약조건을 추가
alter table customer add constraint uq_customer_phone unique (phone_no);
-- ⑤ "가족이 같은 번호를 쓰는 경우가 있다"는 의견이 나와 ④의 제약조건을 삭제
alter table customer drop index uq_customer_phone;
-- 실행결과
desc customer;

-- 문제 9번: 자동 계산 컬럼 · 구조 복사 · 이름 변경 · 삭제
-- ① book 테이블에 price_vat(정수형) 컬럼을 추가
alter table book add column price_vat int generated always as (round(price*1.1)) stored;
-- ② book 테이블의 구조만(데이터는 복사하지 않고) 복사하여 book_backup 테이블 생성
create table book_backup like book;
-- ③ book_backup 테이블의 이름을 book_archive 로 변경
rename table book_backup to book_archive;
-- book_archive 테이블을 삭제
drop table book_archive;
-- 실행결과
show tables;
-- 실행결과
desc book;

-- 문제 10번: 첫 입고 도서 7종 등록하기
-- 데이터 넣기
insert into book(book_id, title, category, price, stock, pub_id) values
('BK001', '처음 배우는 MySQL', 'IT', 25000, 12, 'P01')
,('BK002', '파이썬 데이터 분석 입문', 'IT', 27000, 10, 'P01')
,('BK003', '자바스크립트 실전 가이드', 'IT', 30000, 8, 'P02')
,('BK004', '클린 코드의 기술', 'IT', 28000, 6, 'P02')
,('BK007', '달러구트 꿈 백화점', '소설', 13800, 5, 'P03')
,('BK008', '미드나잇 라이브러리', '소설', 15000, 9, 'P03')
,('BK009', '아주 작은 습관의 힘', '자기개발', 16800, default, 'P02');
-- 실행결과
select book_id, title, category, price, stock, pub_id from book;

-- 문제 11번: 고객 6명 회원 등록하기
-- 데이터 넣기
insert into customer (cust_id, cust_name, email, grade, mileage) values
('C01', '김도윤', 'doyun@bookmaru.kr', 'VIP', 2500)
,('C02', '이수민', 'sumin@bookmaru.kr', default, 300)
,('C03', '박지훈', 'jihun@bookmaru.kr', 'VIP', 2000)
,('C04', '최유진', 'yujin@bookmaru.kr', default, 800)
,('C11', '이하늘', 'haneul@bookmaru.kr', default, default)
,('C12', '정민준', 'minjun@bookmaru.kr', 'VIP', 1200);
desc customer;
-- 실행결과
select * from customer;

-- 문제 12번: 주문 8건 등록
-- 데이터 넣기
insert into  book_order(cust_id, book_id, qty, order_date) values
('C01', 'BK001', 2, '2025-08-01')
,('C01', 'BK003', 1, '2025-08-05')
,('C02', 'BK002', 1, '2025-08-06')
,('C03', 'BK001', 3, '2025-08-10')
,('C03', 'BK004', 1, '2025-08-12')
,('C04', 'BK007', 2, '2025-08-15')
,('C12', 'BK008', 1, '2025-08-18')
,('C01', 'BK009', 4, '2025-08-20');
-- 실행결과
select * from book_order;


-- 문제 13번: 가을 개편: IT 도서 가격 인상과 신간 입고
-- ① category 가 'IT' 인 도서의 price 를 10% 인상
update book set price = price*1.1 
-- ② BK009 의 stock 을 기존 재고에서 20권 늘린다.
where category = 'IT';
select book_id, title, price, price_vat, stock from book;
desc book;
commit;

-- 문제 14번: 가장 최근 주문 1건 취소 처리
-- 데이터 삭제
delete from book_order
order by order_date desc
limit 1;
commit;
-- 실행결과
select * from book_order;

-- 문제 15번:개정판 입고: 있으면 수정, 없으면 등록
-- INSERT ON DUPLICATE KEY UPDATE 문으로 데이터 입력
INSERT into book (book_id, title, category, price, stock, pub_id)
values 
('BK003', '자바스크립트 실전 가이드', 'IT', 34000, 15, 'P02')
ON DUPLICATE KEY UPDATE 
	price = 34000,
    stock = 15;
    
-- INSERT ON DUPLICATE KEY UPDATE 문으로 데이터 입력
INSERT into book (book_id, title, category, price, stock, pub_id)
values 
('BK010', 'SQL 첫걸음', 'IT', 22000, 30, 'P01')
ON DUPLICATE KEY UPDATE 
	price = 22000,
    stock = 30;
    
-- 실행결과
select * from book;
commit;    

-- 문제 16번:고객별 주문 요약 테이블 만들고 채우기
-- ① 명세서대로 customer_summary 테이블을 생성
create table customer_summary
(
cust_id char(3) primary key
,cust_name varchar(20)
,order_cnt int
,total_qty int 
,last_order_date date
);

-- ② customer 와 book_order 를 조인한 SELECT 결과를 INSERT INTO … SELECT 로 customer_summary 에 입력한다. 주문이 없는 고객은 주문건수 0, 총주문수량 0, 최근주문일 NULL 로 나와야 한다.
insert into customer_summary (cust_id, cust_name, order_cnt, total_qty, last_order_date)
select c.cust_id
	,c.cust_name
    ,count(o.order_id) order_cnt
    ,ifnull(sum(o.qty), 0) total_qty
    ,max(o.order_date) last_order_date
from customer c
left join book_order o
on c.cust_id = o.cust_id
group by c.cust_id, c.cust_name;

-- 실행결과
select * from customer_summary order by cust_id;

-- 확인용
select * from customer;
select * from book_order;
desc customer;
desc customer_summary;
desc book_order;
select c.* from customer c
left join book_order o
on c.cust_id = o.cust_id
;

-- 문제 17번:마일리지 보정 이벤트
-- ① book_order 에 주문 이력이 있는 고객의 mileage 를 1,000점 증가
update customer
set mileage = mileage + 1000
where cust_id in (select cust_id from book_order);

-- ② ①이 반영된 뒤, C12 고객의 mileage 를 전체 고객 평균 마일리지(소수점 반올림)로 변경
update customer
set mileage = (select round(avg_m) from (select avg(mileage) as avg_m from customer)as t)
where cust_id = 'C12';

select cust_id, cust_name, mileage from customer;
rollback;

-- 문제 18번:마일리지 등급 일괄 재산정				------------- AI 도움으로 해결 -------------
-- mileage_grade 테이블 생성
CREATE TABLE mileage_grade
(
  grade_name   VARCHAR(10) PRIMARY KEY
 , min_mileage  INT NOT NULL
 , max_mileage  INT NOT NULL
);
-- 데이터 삽입
INSERT INTO mileage_grade
VALUES ('일반', 0, 1999)
     , ('VIP', 2000, 999999);
     
-- inner join
select * from customer c
inner join mileage_grade m
on c.mileage between min_mileage and max_mileage;

-- 각 고객의 grade 를 마일리지가 속한 구간의 grade_name 으로 일괄 변경
update customer c
inner join mileage_grade g
on c.mileage between g.min_mileage and g.max_mileage
set c.grade = g.grade_name;

-- 실행결과
select cust_id, cust_name, mileage, grade from customer order by cust_id;
-- 확인용
select * from mileage_grade;
select * from customer;


-- 문제 19번:주문 이력 없는 고객 정리하기
-- 삭제할 데이터 확인
select * from customer c
where not exists (select 1 from book_order o where o.cust_id = c.cust_id);
-- 데이터 삭제
delete from customer
where not exists (
	select 1
    from book_order o
    where o.cust_id = customer.cust_id
);

-- 실행결과
select cust_id, cust_name, grade from customer;
-- 확인용
select * from book_order;


-- 문제 20번: 출판사 계약 종료: 관련 주문 내역 정리
-- 데이터 삭제
delete o
from book_order o
inner join book b
on o.book_id = b.book_id
where b.pub_id = 'P03'
;
-- 실행결과
select * from book_order;

commit;