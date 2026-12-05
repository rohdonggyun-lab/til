# 멀티모달 데이터 RAG 시스템

이 프로젝트는 PDF 문서에서 텍스트, 표, 이미지를 각각 분리 추출하고, 다중 벡터 검색기를 활용해 관련 문맥을 찾은 뒤 최종 답변을 생성하는 구조를 실습하는 RAG 프로젝트입니다.

## 핵심 흐름

1. PDF 파싱
   - Unstructured Parser로 텍스트, 표, 이미지 요소를 분리
2. 문서 청킹
   - 텍스트는 chunk 단위로 분할
   - 표와 이미지는 요약 후 인덱싱
3. 다중 벡터 검색
   - 텍스트, 표, 이미지 각각 임베딩 저장
   - 관련 문맥을 함께 조회
4. 최종 답변 생성
   - 원본 문맥 + 요약 + 이미지 기반 근거를 조합
   - 영어 응답을 한국어로 번역하는 워크플로까지 확장 가능

## 디렉터리 구조

```text
1104_multimodal_RAG/
├── app/
│   └── main.py
├── config/
│   └── .env.example
├── data/
│   └── PDF 샘플 파일들
├── notebooks/
│   └── README.md
├── prompts/
│   ├── answer_prompt.txt
│   └── image_summary_prompt.txt
├── src/
│   ├── __init__.py
│   ├── config.py
│   ├── data/
│   │   ├── __init__.py
│   │   └── ingest.py
│   ├── generation/
│   │   ├── __init__.py
│   │   └── answer_chain.py
│   ├── pipeline/
│   │   ├── __init__.py
│   │   └── rag_pipeline.py
│   ├── retrieval/
│   │   ├── __init__.py
│   │   └── multi_vector_retriever.py
│   └── utils/
│       ├── __init__.py
│       └── pdf_utils.py
├── tests/
│   └── test_placeholder.py
├── .env.example
├── requirements.txt
└── README.md
```

## PDF 파서 실행

1. `data/sample.pdf` 파일이 있는지 확인합니다.
2. 프로젝트 루트의 `.env`에 Unstructured Transform의 API Keys 화면에서 받은 값을 설정합니다.

   ```env
   UNSTRUCTURED_API_URL=발급된_API_URL
   UNSTRUCTURED_API_KEY=발급된_API_KEY
   ```

3. 프로젝트 폴더에서 실행합니다.

   ```cmd
   python app\main.py
   ```

`app/main.py`는 Transform 작업을 생성하고 완료될 때까지 기다린 뒤, 파싱 JSON을 `data/parsed/`에 저장합니다. 실행 시 PDF가 Unstructured 서비스로 전송됩니다.

## 다음 단계

- `data/`에 PDF 파일 추가
- `src/data/ingest.py`에서 파싱 로직 구현
- `src/retrieval/multi_vector_retriever.py`에서 벡터 검색 구현
- `src/generation/answer_chain.py`에서 답변 생성 체인 구성
- `app/main.py`에서 웹/CLI 인터페이스 연결


## Before / After 출력 확인
![alt text](<스크린샷 2026-11-06 162122.png>)