-- 사용자 계정 발급
-- 로컬 컴퓨터에서만 접속 가능한 사용자 계정
CREATE USER 'dg'@'localhost' identified by '****';

-- 외부 서버에서도 접속 가능한 사용자 생성
CREATE USER 'dg_global'@'localhost' identified by '****';

-- 만든 계정에게 권한 부여하기