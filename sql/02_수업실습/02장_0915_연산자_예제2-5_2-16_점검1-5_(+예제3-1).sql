use hyundai;


 -- 2-5
select *
from 고객
limit 3;


 -- 2-6
select *
from 고객
order by 마일리지 desc
limit 3;


 -- 2-7
select distinct 도시
from 고객;


 -- 2-8 산술연산자
select 
23 + 5 as 더하기,
23 - 5 as 빼기,
23 * 5 as 곱하기,
23 / 5 as 나누기,
23 div 5 as 정수나누기,
23 % 5 as 나머지2;

 -- 2-9
select 
23 >= 5 as '23 >= 5',
23 <= 5 as '23 =< 5',
23 > 23 as '23 > 23',
23 < 23 as '23 < 23',
23 = 23 as '23 = 23',
23 <> 5 as '23 <> 5';


 -- 2-10
select
*
from 고객
where 담당자직위 != '대표이사';

 -- 2-11
select *
from 고객
where 도시 = '부산광역시' and 마일리지 < 1000;

 -- 2-12
 select
 고객번호, 담당자명, 마일리지, 도시
 from 고객
 where 도시 = '부산광역시'
 union
  select
 고객번호, 담당자명, 마일리지, 도시
 from 고객
 where 마일리지 < 1000
 order by 1;
 
  
  -- 2-13
  select *
  from 고객
  where 지역 is null;
  
  update 고객
  set 지역 = null
  where 지역 = '';
  
   -- 2-14
   select 고객번호, 담당자명, 담당자직위
   from 고객
   where 담당자직위 in ('영업 과장' , '마케팅 과장');
   
   -- 2-15
   select 담당자명, 마일리지
   from 고객
   where 마일리지 between 10000 and 200000;
   
    -- 2-16
    select *
    from 고객
    where 도시 like '%광역시' and (고객번호 like '_C%' or 고객번호 like '__c%');
    
    -- 와일드 카드 문자란 => 문자열을 비교하거나 검색할 때 패턴매칭을 위해 사용되는 특수문자
   -- where 고객회사명 regexp
   -- where 도시 regexp
   -- where 고객회사명 regexp '^...푸.$'
   -- where 담당자명 regexp ''
   -- where 담당자명 regexp
   -- where 담당자명 regexp
   -- where 담당자명 regexp
   -- where 담당자명 regexp
   
   -- 문제 1번
   select *
   from 고객
   where 도시 = '서울특별시' and 마일리지 between 15000 and 20000;
   
   -- 문제 2번
   select distinct 지역, 도시
   from 고객
   order by 1;
   
   -- 문제 3번
   select *
   from 고객
   where 도시 in ('춘천시', '과천시', '광명시') and (담당자직위 like '%이사%' or 담당자직위 like '%사원%');
   
   -- 문제 4번
   select *
   from 고객
   where 도시 != '%광역시%' or 도시 != '%특별시%'
   order by 9 desc limit 3;
   
   -- 문제 5번
   select *
   from 고객
   where 지역 is not null and 담당자직위 != '대표 이사';
   
    -- 확인용
   select *
   from 고객
   where 담당자명 regexp '김민재*';
   
   
   -- 3-1 [문자형 함수]
   select char_length('hello'),
			length('hello');
   
   