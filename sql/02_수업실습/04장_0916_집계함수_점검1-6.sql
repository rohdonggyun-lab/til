USE hyundai;

-- 문제 1번
select 
	count(도시)
    ,count(distinct 도시)
from 고객;

-- 문제 2번
select 
	year(주문일) 주문년도
	,count(*) 주문건수
from 주문
group by year(주문일);
 
 -- 문제 3번
 select year(주문일) 주문년도
	,quarter(주문일) 분기
    ,count(*) 주문건수
 from 주문
 group by year(주문일), quarter(주문일);
 
 -- 문제 4번
 select
	month(주문일) 주문월
    ,count(*) 주문건수
 from 주문
 where 발송일 > 요청일
 group by month(주문일)
 order by month(주문일);
 
 -- 문제 5번
 select 제품명
	,sum(재고) 재고합
 from 제품
 where 제품명 like '%아이스크림%'
 group by 제품명;
 
 -- 문제 6번
 select 
 case 
	when 마일리지 > 50000 then 'VIP 고객'
    else '일반고객'
    end 고객구분
,count(*) 고객수
,avg(마일리지)
 from 고객
 group by 	
 case
	when 마일리지 > 50000 then 'VIP 고객'
	else '일반고객'
	end;
 
 
-- select * from 고객;
