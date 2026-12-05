use hyundai;

-- 집계 함수

-- 4-1
select count(*)
	, count(고객번호)
    , count(도시)
    , count(지역)
from 고객;


-- 4-2
select sum(마일리지)
	,avg(마일리지)
    ,min(마일리지)
    ,max(마일리지)
from 고객;


-- 4-3
select sum(마일리지)
	,avg(마일리지)
    ,min(마일리지)
    ,max(마일리지)
from 고객
where 도시 = '서울특별시';



-- 4-4
select 도시
	,count(*) as 고객수
    ,avg(마일리지) as 평군마일리지
from 고객
group by 도시;

-- 4-5
select 담당자직위
	,도시
    ,count(*) 고객수
    ,avg(마일리지) 평균마일리지
from 고객
group by 담당자직위, 도시
order by 담당자직위, 도시;


-- 4-6
select 도시
	,count(*) 고객수
    ,avg(마일리지) 평균마일리지
from 고객
group by 도시
having count(*) >=10;


-- 4-7
select 도시
	,sum(마일리지) as 마일리지합
from 고객
where 고객번호 like 'T%'
group by 도시
having sum(마일리지) >= 1000;


-- [with rollup] 그룹별로 소계와 전체 총계를 한번에 확인하고 싶을 때 사용
-- 4-8
select ifnull(도시, '총계')
	,count(*) as 고객수
    ,avg(마일리지) as 평균마일리지
from 고객
where 지역 is null
group by 도시
with rollup;


-- 4-9
-- select 담당자직위 from 고객;
select 
	담당자직위
    ,도시
    ,count(*) 고객수
from 고객
where 담당자직위 like '%마케팅%'
group by 담당자직위, 도시
with rollup;


-- 4-10 이거 그럼 null 다르게 어떻게 표시해?!?!!??!?!?!!??!?!
select 지역
	,count(*) as 고객수, grouping(지역) as 구분, grouping(도시) as 도시
from 고객
where 담당자직위 = '대표 이사'
group by 지역, 도시
with rollup;


-- 4-10
select group_concat(distinct 지역) from 고객; 