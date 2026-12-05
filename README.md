# TIL — Today I Learned

AI 서비스 개발 과정을 들으며 실습하고 배운 것을 주제별로 모아 둔 곳입니다.

| 주제 | 기간 | 배운 내용 | 폴더 |
|---|---|---|---|
| SQL | 2026.09 | SELECT부터 집계·조인·서브쿼리·DML·DDL, HR 팀 프로젝트 스키마 설계 | [sql](./sql) |
| LangChain 챗봇 | 2026.09 ~ 10 | LCEL 기본 구조, 프롬프트·메모리, 문서 기반 챗봇, Gradio 웹 UI | [langchain-chatbot](./langchain-chatbot) |
| LLM · RAG | 2026.10 | Tool Calling, RAG(로더·분할·임베딩·벡터DB), LCEL 체인, LangGraph, 하이브리드 검색·리랭킹 | [llm](./llm) |
| 멀티모달 RAG | 2026.11 | PDF 추출 → VLM 이미지 요약 → 임베딩·체인 → Streamlit 앱 | [multimodal](./multimodal) |
| 백엔드 | 2026.11 ~ 12 | 객체지향·SOLID, TCP/IP·소켓 프로그래밍, FastAPI·Pydantic·ORM, MySQL 회원관리, 인증 | [backend](./backend) |

## 관련 결과물

- [fashionRAG-assistant](https://github.com/rohdonggyun-lab/fashionRAG-assistant) — 이미지를 직접 검색해 스타일링을 조언하는 멀티모달 RAG
- [multimodal-rag](https://github.com/rohdonggyun-lab/multimodal-rag) — IR 자료의 표·그래프까지 읽어 수치로 답하는 문서 RAG

## 참고

- 수업 자료(강의 PDF, 시험, 데이터셋)와 API 키는 넣지 않았습니다.
- 노트북은 실행 결과를 지운 상태입니다. 실행하려면 각 폴더의 `requirements.txt`를 설치하고 `.env`에 본인 키를 넣어 주세요.
