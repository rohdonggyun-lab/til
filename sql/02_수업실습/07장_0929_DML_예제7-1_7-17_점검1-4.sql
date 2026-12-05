use hyundai;


-- 인서트 공부 / 새롭게 행/튜플/레코드 값을 추가할 때 사용

desc 부서;
select * from 부서;

insert into 부서 values ('A5', '마케팅부');
insert into 부서(부서번호) values ('A6');
commit;

desc 제품;

insert into 제품 values (91, '연어피클소스', null, 5000,40);
insert into 제품(제품번호,제품명, 재고, 단가) values (91, '연어피클소스', null, 5000,40);


insert into 사원(사원번호, 이름, 직위, 성별, 입사일) 
values ('E20', '김사과', '수습사원', '남', curdate())
	,('E21', '박바나나', '수습사원', '여', curdate())
    ,('E22', '정오렌지', '수습사원', '여', curdate());
    
    
-- 업데이트 공부 / 기존 행에 있는 데이터값을 변경할 때 사용
-- update 테이블명
-- set 컬럼명1 = 값1, 컬럼명2 = 값2
-- where 조건

-- 예제 7-5
update 사원
set 이름 = '김레몬'
where 사원번호 = 'E20';

-- 예제 7-6
update 제품
set 포장단위 = '200 ml bottles'
where 제품번호 = 91;

-- 예제 7-7
update 제품
set 단가 = 단가*1.1, 재고 = 재고 - 10
where 제품번호 = 91;
commit;


-- delete 공부 / 기존 행을 삭제           -- truncate는 되돌리기가 안됨, delete는 가능
-- 예제 7-8
delete from 테이블명 where 조건;
delete from 제품 where 제품번호 = 91;
rollback;

-- 예제 7-9
delete from 사원
order by 입사일 desc
limit 3;

commit;

select @@autocommit;
set autocommit = 0;

select * from 제품;


-- insert on duplicate key update    --레코드가 없다면 새롭게 추가하고, 이미 있다면 데이터를 변경하는 경우에 사용
-- 7-10
insert into 제품(제품번호, 제품명, 단가, 재고)
values(91, '연어피클핫소스', 단가=6000, 재고=50)
on duplicate key update
제품명 = '연어피클핫소스', 단가 = 6000, 재고 = 50;
commit;

-- insert into select            -- SELECT문의 결과를 다른 테이블에 삽입하려면 INSERT문에서 VALUES 대신SELECT 문장을 넣음
-- 예제 7-11
create table 고객주문요약(
	고객번호 char(5) primary key,
    고객회사명 varchar(50),
    주문건수 int,
    최종주문일 date
);
select * from 고객주문요약;

insert into 고객주문요약
	select 고객.고객번호, 고객.고객회사명, count(*), max(주문일)
	from 고객, 주문
	where 고객.고객번호 = 주문.고객번호
	group by 고객.고객번호, 고객회사명;

-- update select -- 변경할 값을 얻기 위해서는 SET절에서 SELECT문을 사용함
-- 예제 7-12
update 제품
set 단가 = (
select * from
(
select avg(단가)
from 제품
where 제품명 like '%소스%' ) as t)
where 제품번호 = 91;
commit;

select * from 제품 where 제품번호 = 91;
rollback;

select 고객번호, 마일리지 from 고객;
-- 예제 7-13
update 고객
	,(
	select distinct 고객번호
	from 주문
	) as 주문고객
set 마일리지 = 마일리지 * 1.1
where 고객.고객번호 in (주문고객.고객번호);




-- update join      --  INNER JOIN을 사용하여 다른 테이블의 행과 일치하는 행을 수정할 수 있음
update 고객
inner join 마일리지등급
on 마일리지 between 하한마일리지 and 상한마일리지
set 마일리지 = 마일리지 + 1000
where 등급명 = 'S';
rollback;
select s from 마일리지등급;


select * from 고객 where 등급명 = 'S';
desc 등급명;



-- delete select                   -- DELETE문에서도 삭제할 레코드를 찾기 위하여 서브쿼리를 사용할 수 있음
-- 예제 7-15
delete from 주문
	where 주문번호 not in (
						select distinct 주문번호
                        from 주문세부
                        );



-- delete join
-- 예제 7-16

/*Non-ANSI SQL*/
DELETE 주문
      ,주문세부
FROM 주문
    ,주문세부
WHERE 주문.주문번호 = 주문세부.주문번호
AND 주문.주문번호 = 'H0248';


-- 예제 7- 17
DELETE 고객
FROM 고객
LEFT JOIN 주문
ON 고객.고객번호 = 주문.고객번호
WHERE 주문.고객번호 IS NULL;

SELECT *
FROM 고객
WHERE 고객번호 IN ('BQQZA', 'RISPA', 'SSAFI', 'TTRAN');




-- 점검문제 1번
insert into 제품
values (95, '망고베리 아이스크림', '400g', 800, 30);

-- 점검문제 2번
insert into 제품
values (96, '눈꽃빙수맛 아이스크림', null, 2000, null);

-- 점검문제 3번
update 제품 set 재고 = 30 where 제품번호 = 96;

-- 점검문제 4번
delete 부서
from 부서
left join 사원
on 사원.부서번호 = 부서.부서번호
where 사원.부서번호 is null;

-- 확인용
select * from 제품;
select *
from 부서
left join 사원
on 부서.부서번호 = 사원.부서번호;
rollback;


delete 부서 
from 부서
where 부서번호 not in (select distinct 부서번호 from 사원 where 부서번호 is not null);

delete from 부서
where 부서번호 not in (select distinct 부서번호 from 사원 where 부서번호 is not null);
select * from 부서;

select @@autocommit;
set autocommit=1;



-- ---------------------------------------------------------------
drop table 현대학사




