use 현대학사;

create table 학과
(
학과번호 char(2),
학과명 varchar(20),
학과장명 varchar(20)
);

insert into 학과 
values 
	( 'AA', '컴퓨터공학과', '배경민' ), 
    ('BB', '소프트웨어학과', '김남준'), 
    ('CC', '디자인융합학과', '박선영');

select * from 학과;

select @@autocommit;

create table 학생
(
학번 char(5)
,이름 varchar(20)
,나이 int
,연락처 int
,학과명 varchar(20)
);

desc 학생;

alter table 학생 change column 학과면 학과명 varchar(20);
alter table 학생 change column 나이 생일 date;

alter table 학생 change column 연락처 연락처 varchar(20);
alter table 학생 change column 학과명 학과번호 char(2);

insert into 학생
values
('S0001', '이윤주', '2020-01-30', 01033334444, 'AA' )
,('S0001', '이승은', '2021-02-23', null, 'AA')
,('S0002', '백재용', '2018-03-31', 01077778888, 'DD');

select * from 학생;


drop table 학과;

create table 학과
(
학과번호 char(2) primary key,
학과명 varchar(20) not null,
학과장명 varchar(20)
);


create table 학과
(
학과번호 char(2),
학과명 varchar(20) not null,
학과장명 varchar(20),
primary key(학과번호)
);

drop table 학생;

create table 학생
(
학번 char(5) 
,이름 varchar(20) not null
,생일 date not null
,연락처 varchar(20)
,학과번호 char(2)
,성별 char(1)
,등록일 date default(curdate())
,primary key(학번)
,unique(연락처)
,check(성별 in ('남', '여'))
,foreign key (학과번호) references 학과(학과번호)
);

-- 예제 8-14
create table 과목
(
과목번호 char(5) primary key
,과목명 varchar(20) not null
,학점 int not null check(학점 between 2 and 4)
,구분 varchar(20) check (구분 in ('전공', '교양', '일반'))

);

-- 예제 8-15
create table 수강_1
(
수강년도 char(4) not null
,수강학기 varchar(20) not null check (수강학기 in ('1학기','2학기','여름학기','겨율학기')) 
,학번 char(5) not null 
,과목번호 char(5) not null 
,성적 float check(성적 between 0 and 4.5)
,primary key (수강년도, 수강학기, 학번, 과목번호)
,foreign key (학번) references 학생(학번)
,foreign key (과목번호) references 과목(과목번호)
);


-- 예제 8-16
create 
