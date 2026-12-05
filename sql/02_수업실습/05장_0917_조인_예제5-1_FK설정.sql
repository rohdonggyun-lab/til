USE hyundai;



-- [조인 종류 확인]
select 사원.이름 '사원명',
	부서.부서번호 '부서명_부서번호',
	부서.부서명 '부서명'
    ,사원.부서번호 '사원_사원번호'
from 부서
cross join 사원
where 이름 = '배재용';
-- 크로스 조인은 의미 없음

-- [만약 사원이 부서번호를 할당 못받으면!!!!!!]
update 사원 set 부서번호 = null where 사원번호 = 'E10';
commit;


-- 사원에서 사원으로
Alter table 사원
	add constraint fk_사원_상사
		foreign key (상사번호) references 사원(사원번호);
        
-- 부서에서 사원으로
alter table 사원
	add constraint fk_사원_부서
foreign key (부서번호) references 부서 (부서번호);

-- 사원에서 주문으로
Alter table 주문
	add constraint fk_주문_사원
		foreign key (사원번호) references 사원(사원번호);

-- 고객에서 주문으로
Alter table 주문
	add constraint fk_주문_고객
		foreign key (고객번호) references 고객(고객번호);
        
-- 주문에서 주문세부로
alter table 주문세부
	add constraint fk_주문세부_주문
		foreign key (주문번호) references 주문(주문번호);
        
-- 제품에서 주문세부로
alter table 주문세부
	add constraint fk_주문세부_제품
		foreign key (제품번호) references 제품(제품번호);


