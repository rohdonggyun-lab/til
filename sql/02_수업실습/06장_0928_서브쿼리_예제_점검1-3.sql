use hyundai;

-- 예제 6-2
select 고객회사명, 담당자명
from 고객 
where 고객번호 = (select 고객번호 from 주문 where 주문번호 = 'H0250');
-- inner join버전
select 고객회사명, 담당자명
from 고객
inner join 주문
on 고객.고객번호 = 주문.고객번호
where 주문번호 = 'H0250';



-- 예제 6-3
select 담당자명, 고객회사명, 마일리지
from 고객
where 마일리지 > (select min(마일리지) from 고객 where 도시 = '부산광역시');

-- 예제 6-4
select count(*) 부산_주문건수
from 주문
where 고객번호 in (select 고객번호 from 고객 where 도시='부산광역시');

-- 예제 6-5 any 사용
select 담당자명, 고객회사명, 마일리지
from 고객
where 마일리지 > any (select 마일리지 from 고객 where 도시 ='부산광역시');


-- 예제 6-6 all 사용
select 담당자명, 고객회사명, 마일리지
from 고객
where 마일리지 > all (select avg(마일리지) from 고객 group by 도시);

-- 예제 6-7 in 사용
select 고객번호
	, 고객회사명
from 고객
where 고객번호 in (select distinct 고객번호 from 주문);

select distinct 고객.고객번호
	,고객회사명
from 고객
inner join 주문
on 고객.고객번호 = 주문.고객번호;
-- exists 사용
select 고객.고객번호, 고객.고객회사명
from 고객
where exists(select * from 주문 where 주문.고객번호 = 고객.고객번호);

-- 예제 6-8 having 절에 서브쿼리 사용
select 도시
	,avg(마일리지) 평균마일리지
from 고객
group by 도시
having avg(마일리지) >   (select avg(마일리지) from 고객);


-- 예제 6-9 from 절에 서브쿼리 사용 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!모르겠음 왜 
select 담당자명
	,고객회사명
    ,마일리지
    ,도시_평균마일리지
    ,도시_평균마일리지 - 마일리지 as 차이
from 고객
	,(select 도시, avg(마일리지) as 도시_평균마일리지 from 고객 group by 도시) as 도시별요약
where 고객.도시 = 도시별요약.도시;


select 도시, avg(마일리지)
from 고객
group by 도시;
    
-- 1. 고객테이블과 도시별요약 테이블이 있다고 생각
-- 2. 두 테이블간에 공통컬럼 '도시'를 기반으로 조인 조건 작성
-- 3. 도시 컬럼 양쪾 모두 들어가 있기 때문에 도시를 보고싶으면, 고객.도시 또는 도시별요약.도시
-- 4. 도시를 공통 컬럼으로 조인하면 각 고객 에 대하여 고객이 위치한 도시의 평균마일리지를 행단위로 얻을 수 있다
-- 5. 고객이 위치한 도시의 평균마일리지와 각 고객의 마일리지의 차도 구할 수 있다.


-- 예제 6-10 select 절에 서브쿼리 사용
select 고객번호
	,담당자명
    ,


-- 예제 6-12
select 사원번호, 이름, 상사번호, (select 이름 from 사원 a where a.사원번호=b.상사번호) 상사이름
from 사원 b;

desc 사원;

-- 예제 6-13
SELECT 도시
      ,담당자명
      ,고객회사명
      ,마일리지
FROM 고객
WHERE (도시, 마일리지) IN (SELECT 도시, MAX(마일리지) FROM 고객 GROUP BY 도시);

SELECT 도시, MAX(마일리지)
FROM 고객
GROUP BY 도시;


-- 문제 1
select (select 부서명 from 부서 where 부서.부서번호=사원.부서번호) as 부서명
from 사원
where 이름 = '배재용'
;

desc 사원;
desc 부서;

-- 문제 2
select 제품.제품번호
	,제품.제품명
    ,제품.포장단위
    ,제품.단가
    ,제품.재고
	,재고*제품.단가
from 제품
left join 주문세부
on 제품.제품번호=주문세부.제품번호
where 주문세부.제품번호 is null;

desc 제품;

select *
from 제품 p
where not exists (
select 1 from 주문세부 d where p.제품번호 = d.제품번호 
);


desc 제품;

-- 문제 3
select 담당자명, 고객회사명, 주문건수, 최초주문일, 최종주문일
from 고객
,(
select 고객번호, count(*) 주문건수,
		min(주문일) 최초주문일,
        max(주문일) 최종주문일
from 주문
group by 고객번호
) as 고객별주문
where 고객.고객번호 = 고객별주문.고객번호;


desc 고객;
desc 주문;

