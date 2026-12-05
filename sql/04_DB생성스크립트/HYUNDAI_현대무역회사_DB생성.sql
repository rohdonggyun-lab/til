#######################################################
# 현대무역회사(HYUNDAI)
# 강사:서유미
# 실습 DATABASE명: HYUNDAI
# 작성일:2026-09-13
#######################################################


DROP DATABASE IF EXISTS HYUNDAI;

CREATE DATABASE HYUNDAI DEFAULT CHARSET  utf8mb4 COLLATE  utf8mb4_general_ci;

USE HYUNDAI;

CREATE TABLE 부서(
  부서번호 CHAR(2) PRIMARY KEY,
  부서명 VARCHAR(20)
 ) DEFAULT CHARSET=utf8mb4;



CREATE TABLE 사원(
  사원번호 CHAR(3) PRIMARY KEY,
  이름 VARCHAR(20),
  영문이름 VARCHAR(20),
  직위 VARCHAR(10),
  성별 CHAR(2),
  생일 DATE,
  입사일 DATE,
  주소 VARCHAR(50),
  도시 VARCHAR(20),
  지역 VARCHAR(20),
  집전화 VARCHAR(20),
  상사번호 CHAR(3),
  부서번호 CHAR(2)
  ) DEFAULT CHARSET=utf8mb4;
  
  


CREATE TABLE 고객(
   고객번호 CHAR(5) PRIMARY KEY,
   고객회사명 VARCHAR(30),
   담당자명 VARCHAR(20),
   담당자직위 VARCHAR(20),
   주소 VARCHAR(50),
   도시 VARCHAR(20),
   지역 VARCHAR(20),
   전화번호 VARCHAR(20),
   마일리지 INT
  ) DEFAULT CHARSET=utf8mb4;



CREATE TABLE 제품(
  제품번호 INT PRIMARY KEY,
  제품명 VARCHAR(50),
  포장단위 VARCHAR(30),
  단가 INT,
  재고 INT
  ) DEFAULT CHARSET=utf8mb4;




CREATE TABLE 주문(
  주문번호 CHAR(5) PRIMARY KEY,
  고객번호 CHAR(5),
  사원번호 CHAR(3),
  주문일 DATE,
  요청일 DATE,
  발송일 DATE
  ) DEFAULT CHARSET=utf8mb4;




CREATE TABLE 주문세부(
  주문번호 CHAR(5),
  제품번호 INT,
  단가 INT,
  주문수량 INT,
  할인율 FLOAT,
  PRIMARY KEY(주문번호, 제품번호)
 ) DEFAULT CHARSET=utf8mb4;




CREATE TABLE 마일리지등급(
  등급명 CHAR(1) PRIMARY KEY,
  하한마일리지 INT,
  상한마일리지 INT
  ) DEFAULT CHARSET=utf8mb4;
  
  
  
  SHOW VARIABLES LIKE 'secure_file_priv';
  
select count(*) from 고객;
select count(*) from 마일리지등급;
select count(*) from 부서;
select count(*) from 사원;
select count(*) from 제품;
select count(*) from 주문;
select count(*) from 주문세부;


grant all privileges on hyundai.*TO 'dg'@'localhost';
FLUSH PRIVILEGES;




create database 현대학사 default charset utf8mb4 collate utf8mb4_general_ci;
grant all privileges on 현대학사.*To 'dg'@'localhost';
FLUSH PRIVILEGES;