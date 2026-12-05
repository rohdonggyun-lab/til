USE HYUNDAI;
show tables;

select * from 고객 order by 고객회사명 desc;

select 고객번호, 담당자명, 고객회사명, 마일리지 as 포인트, 마일리지 * 1.1 as '10% 인상된 마일리지' from 고객;


SELECT 고객번호, 담당자명, 마일리지 FROM 고객 WHERE 마일리지 >= 100000;


SELECT 고객번호, 담당자명, 도시, 마일리지
FROM 고객 
WHERE 도시 = '서울특별시'
ORDER BY 마일리지 desc;




