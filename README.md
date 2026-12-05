# 🕰 TIL : Today I Learned

> AI 서비스 개발 과정을 들으며 배운 개념과 실습을 주제별로 정리합니다 <br/>
> 각 항목을 펼치면 해당 실습 파일로 이동합니다

<br/>

## 🐍 Python 객체지향

### 클래스와 객체

<details>
<summary>목차 보기</summary>

- [클래스와 객체 실습](<./backend/1116_backend/1_class_object_실습.ipynb>)
- [생성자·소멸자 실습](<./backend/1116_backend/2_생성자소멸자_실습.ipynb>)
- [클래스·객체 복습 테스트](<./backend/1116_backend/class_object_복습테스트.ipynb>)
- [접근 제어 실습](<./backend/1117_backend_class(3)/3_접근제어_실습.ipynb>)
- [급여 계산 예제](<./backend/1117_backend_class(3)/employee_payroll_01.py>)

</details>

### 상속과 다형성

<details>
<summary>목차 보기</summary>

- [상속 실습](<./backend/1118_backend_/오전_상속_실습.ipynb>)
- [다형성 실습](<./backend/1118_backend_/오후_다형성_실습.ipynb>)
- [레드 드래곤 RPG 만들기](<./backend/1118_backend_/red_dragon_RPG.ipynb>)
- [다형성: 제품 도메인](<./backend/1119_backend_SOLID_etc/다형성_제품도메인.ipynb>)
- [결제수단 정산 실습](<./backend/1119_backend_SOLID_etc/실습_결제수단정산.ipynb>)

</details>

### 설계 원칙

<details>
<summary>목차 보기</summary>

- [SOLID 클래스 설계 원칙](<./backend/1119_backend_SOLID_etc/10_SOLID_클래스설계원칙.ipynb>)
- [디자인 패턴](<./backend/1119_backend_SOLID_etc/11_디자인패턴.ipynb>)

</details>

### 쓰레드

<details>
<summary>목차 보기</summary>

- [쓰레드 기초](<./backend/1203_AIservice-fastapi_basic/step_thread/01_thread_basic.py>)
- [인자·결과·데몬 쓰레드](<./backend/1203_AIservice-fastapi_basic/step_thread/02_args_result_daemon.py>)
- [경쟁 상태와 Lock](<./backend/1203_AIservice-fastapi_basic/step_thread/03_race_condition_lock.py>)
- [GIL: CPU 작업 vs I/O 작업](<./backend/1203_AIservice-fastapi_basic/step_thread/04_gil_cpu_vs_io.py>)
- [ThreadPoolExecutor](<./backend/1203_AIservice-fastapi_basic/step_thread/05_threadpool_executor.py>)
- [Queue로 생산자·소비자](<./backend/1203_AIservice-fastapi_basic/step_thread/06_queue_producer_consumer.py>)
- [실습: 주문 처리 시스템](<./backend/1203_AIservice-fastapi_basic/step_thread/08_practice_order_system.py>)

</details>

<br/>

## 🌐 네트워크

### TCP/IP

<details>
<summary>목차 보기</summary>

- [TCP/IP 기초](<./backend/1120_TCPIP/tcp_ip.py>)
- [내 네트워크 정보 확인하기](<./backend/1124_network_programming/lab/student/lab1_socket_basics/my_network_info.py>)
- [HTTP 요청을 직접 보내기](<./backend/1124_network_programming/lab/student/lab1_socket_basics/raw_http_client.py>)

</details>

### 소켓 프로그래밍

<details>
<summary>목차 보기</summary>

- [에코 서버·클라이언트](<./backend/1124_network_programming/lab/student/lab2_echo>)
- [나만의 프로토콜 만들기](<./backend/1124_network_programming/lab/student/lab3_protocol>)
- [다중 클라이언트 (쓰레드 서버)](<./backend/1124_network_programming/lab/student/lab4_multi_client>)
- [채팅 서버](<./backend/1124_network_programming/lab/student/lab5_chat>)
- [UDP·포트 점검 도구](<./backend/1124_network_programming/lab/student/lab6_tools>)
- [과제: 주식 시세 서버](<./backend/1123_network_programming/assignment>)

</details>

<br/>

## 🗄 Database (MySQL)

### SQL 기본

<details>
<summary>목차 보기</summary>

- [사용자 계정 생성](<./sql/02_수업실습/01장_0914_사용자계정생성.sql>)
- [기본 질의문](<./sql/02_수업실습/02장_0914_기본질의문_예제2-1_2-4.sql>)
- [연산자](<./sql/02_수업실습/02장_0915_연산자_예제2-5_2-16_점검1-5_(+예제3-1).sql>)
- [집계 함수](<./sql/02_수업실습/04장_0916_집계함수_예제4-1_4-12.sql>)
- [조인과 FK](<./sql/02_수업실습/05장_0917_조인_예제5-1_FK설정.sql>)
- [서브쿼리](<./sql/02_수업실습/06장_0928_서브쿼리_예제_점검1-3.sql>)
- [DML (INSERT·UPDATE·DELETE)](<./sql/02_수업실습/07장_0929_DML_예제7-1_7-17_점검1-4.sql>)
- [DDL (CREATE·ALTER·DROP)](<./sql/02_수업실습/08장_0929_DDL_예제8-2_8-15.sql>)

</details>

### 문제 풀이 (서점 DB)

<details>
<summary>목차 보기</summary>

- [SELECT 기초](<./sql/03_bookstore_워크북/01_0915_미니테스트_SELECT기초.sql>)
- [단일행 함수](<./sql/03_bookstore_워크북/02_0916_미니테스트_단일행함수.sql>)
- [집계 함수](<./sql/03_bookstore_워크북/03_0917_리마인드테스트_집계함수.sql>)
- [조인](<./sql/03_bookstore_워크북/04_0918_리마인드테스트_조인.sql>)
- [서브쿼리 30문제](<./sql/03_bookstore_워크북/05_0928_서브쿼리_30문제.sql>)
- [DDL·DML 워크북](<./sql/03_bookstore_워크북/06_0930_북마루_SQL_DDL_DML_워크북.sql>)

</details>

### 팀 프로젝트: HR 스키마 설계 (Team8)

<details>
<summary>목차 보기</summary>

- [HR 스키마 + 데이터](<./sql/05_HR_팀프로젝트/01_0918_HR_스키마+데이터.sql>)
- [ERD 스크립트](<./sql/05_HR_팀프로젝트/02_0918_HR_Team8_ERD스크립트.sql>)
- [스키마 수정본](<./sql/05_HR_팀프로젝트/03_HR_스키마_수정본.sql>)

</details>

<br/>

## ⚡ Backend (FastAPI)

### FastAPI 기본

<details>
<summary>목차 보기</summary>

- [시작하기](<./backend/1203_AIservice-fastapi_basic/step_start/main.py>)
- [라우팅](<./backend/1203_AIservice-fastapi_basic/step_routing/main.py>)
- [HTTP 메서드](<./backend/1126/http_method>)
- [Pydantic 데이터 검증](<./backend/1203_AIservice-fastapi_basic/step_pydantic/main.py>)
- [Pydantic 실무 과제](<./backend/1126/assignment/main.py>)

</details>

### DB 연동

<details>
<summary>목차 보기</summary>

- [메모 앱 (FastAPI + MySQL)](<./backend/1125_fastapi_memo>)
- [MySQL 회원관리](<./backend/1203_AIservice-fastapi_basic/step_user_mysql/student/v1/main.py>)
- [ORM: 모델과 테이블 만들기](<./backend/1203_AIservice-fastapi_basic/step_orm_basic/student/01_model_create_all/main.py>)
- [ORM: Depends로 세션 주입](<./backend/1203_AIservice-fastapi_basic/step_orm_basic/student/02_create_depends/main.py>)
- [ORM: 조회](<./backend/1203_AIservice-fastapi_basic/step_orm_basic/student/04_read_users/main.py>)
- [ORM 실습: 상품](<./backend/1203_AIservice-fastapi_basic/step_orm_basic/student/05_practice_products/main.py>)
- [재고관리 v1](<./backend/1203_AIservice-fastapi_basic/product_v1/product_v1/student/main.py>)

</details>

### 인증

<details>
<summary>목차 보기</summary>

- [인코딩과 해싱](<./backend/1203_AIservice-fastapi_basic/step_auth/01_encoding_hashing/main.py>)
- [Basic 인증](<./backend/1203_AIservice-fastapi_basic/step_auth/02_basic_auth/main.py>)
- [JWT 기초](<./backend/1203_AIservice-fastapi_basic/step_auth/03_jwt_basics/main.py>)
- [JWT로 API 보호하기](<./backend/1203_AIservice-fastapi_basic/step_auth/04_jwt_api/main.py>)
- [리프레시 토큰](<./backend/1203_AIservice-fastapi_basic/step_auth/05_refresh_token/main.py>)
- [세션](<./backend/1203_AIservice-fastapi_basic/step_auth/06_session/main.py>)
- [실습: 로그인 메모 앱](<./backend/1203_AIservice-fastapi_basic/step_auth/07_practice_memo/main.py>)
- [FastAPI에서 쓰레드풀 쓰기](<./backend/1203_AIservice-fastapi_basic/step_thread/07_fastapi_threadpool/main.py>)

</details>

### 종합: AI 에이전트 챗봇 시스템

<details>
<summary>목차 보기</summary>

- [FastAPI + DB + LLM 챗봇 (회원·주문·RAG)](<./backend/1112_ai_agent_chatbot_system>)

</details>

<br/>

## 🦜 LangChain · LLM

### LangChain 기초 (LCEL)

<details>
<summary>목차 보기</summary>

- [Lesson 1](<./langchain-chatbot/langchain-web-chatbot/lesson01.ipynb>)
- [Lesson 2](<./langchain-chatbot/langchain-web-chatbot/lesson02.ipynb>)
- [Day1-1 실습](<./langchain-chatbot/langchain-web-chatbot/[Day1_1]실습.ipynb>)
- [Day1-2 실습](<./langchain-chatbot/langchain-web-chatbot/[Day1_2]실습.ipynb>)
- [Day1-3 종합 실습](<./langchain-chatbot/langchain-web-chatbot/[Day1_3]_종합_실습.ipynb>)
- [Day1-4 실습](<./langchain-chatbot/langchain-web-chatbot/[Day1_4]실습.ipynb>)
- [Day1-5 실습](<./langchain-chatbot/langchain-web-chatbot/[Day1_5]실습.ipynb>)

</details>

### 챗봇 과제

<details>
<summary>목차 보기</summary>

- [과제 1](<./langchain-chatbot/langchain-web-chatbot/과제1.ipynb>) · [2](<./langchain-chatbot/langchain-web-chatbot/과제2.ipynb>) · [3](<./langchain-chatbot/langchain-web-chatbot/과제3.ipynb>) · [4](<./langchain-chatbot/langchain-web-chatbot/과제4.ipynb>) · [5](<./langchain-chatbot/langchain-web-chatbot/과제5.ipynb>)
- [도전과제: 페르소나 챗봇](<./langchain-chatbot/langchain-web-chatbot/[Day1_4]_도전과제_완성.ipynb>)

</details>

### LLM 활용

<details>
<summary>목차 보기</summary>

- [고객 VOC 분석](<./llm/1007_PR_analysis/[노동균]_과제_고객VOC분석_ver2(문제3수정본).ipynb>)
- [뉴스 모니터링](<./llm/1007_PR_analysis/실습_뉴스모니터링.ipynb>)
- [Tool Calling 실습](<./llm/1008_tool_calling/toolcalling_Pratice.ipynb>)
- [Tool Calling 실무 과제](<./llm/1008_tool_calling/[노동균]_과제_ToolCalling_실무용.ipynb>)

</details>

<br/>

## 🔎 RAG

### RAG 기초

<details>
<summary>목차 보기</summary>

- [RAG 개념과 단순 RAG](<./llm/1012_RAG/[Day5_1]실습_RAG개념과_단순RAG.ipynb>)
- [DocumentLoader와 TextSplitter](<./llm/1012_RAG/[Day5_2]실습_DocumentLoader와_TextSplitter.ipynb>)
- [Embedding과 VectorStore](<./llm/1012_RAG/[Day5_3]실습_Embedding과_VectorStore.ipynb>)
- [과제: 도서관 책봇](<./llm/1012_RAG/[노동균]_[Day5_과제]한빛시립도서관_책봇_RAG종합실습.ipynb>)
- [자습: 가장 간단한 RAG 구조](<./llm/1013_rag_self_study/가장_간단한_RAG_구조.ipynb>)

</details>

### RAG 체인과 검색 품질

<details>
<summary>목차 보기</summary>

- [Retriever와 LCEL RAG 체인](<./llm/1013_RAG_combining/[Day6_1]실습_Retriever와_LCEL_RAG체인.ipynb>)
- [검색 품질 개선](<./llm/1013_RAG_combining/[Day6_2]실습_검색품질_개선.ipynb>)
- [하이브리드 검색과 리랭킹](<./llm/1019_hybrid-rag&reranking/심화2_하이브리드검색_리랭킹_기초실습.ipynb>)
- [RAG 고도화 전략](<./llm/1015_advanced_RAG/[Day8_1]심화1_RAG_고도화_전략_멀티모달.ipynb>)
- [종합: 소득세법 멀티 RAG 챗봇](<./llm/1015_advanced_RAG/종합실습_소득세법_멀티RAG챗봇_워크북.ipynb>)

</details>

### LangGraph

<details>
<summary>목차 보기</summary>

- [Hello LangGraph](<./llm/1014_LangGraph/hello_langgraph.ipynb>)
- [대화형 RAG와 LangGraph](<./llm/1014_LangGraph/[Day7_1]실습_대화형RAG와_LangGraph.ipynb>)

</details>

<br/>

## 🖼 멀티모달 RAG

### PDF 속 글·표·그림을 읽는 RAG

<details>
<summary>목차 보기</summary>

- [① PDF에서 텍스트·표·이미지 추출](<./multimodal/1104_multimodal_RAG/01_데이터추출__연습본.ipynb>)
- [② VLM으로 표·이미지 요약](<./multimodal/1105_multimodal_VLM/02_요약생성_학습.ipynb>)
- [③ 임베딩과 최종 체인](<./multimodal/1106_multimodal/03_임베딩_최종체인_연습.ipynb>)
- [④ Streamlit 웹 앱](<./multimodal/1111_streamlit_assistant/app.py>)

</details>

<br/>

## 🚀 관련 결과물

- [fashionRAG-assistant](https://github.com/rohdonggyun-lab/fashionRAG-assistant) — 이미지를 직접 검색해 스타일링을 조언하는 멀티모달 RAG
- [multimodal-rag](https://github.com/rohdonggyun-lab/multimodal-rag) — IR 자료의 표·그래프까지 읽어 수치로 답하는 문서 RAG
