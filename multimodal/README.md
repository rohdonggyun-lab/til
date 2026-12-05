# 멀티모달 RAG — 2026.11

PDF 안의 글·표·그림을 모두 읽는 RAG를 단계별로 만들고, 마지막에 웹 앱으로 바꿨습니다.

```
1104 추출  →  1105 요약(VLM)  →  1106 임베딩·최종 체인  →  1111 Streamlit 앱
```

| 폴더 | 배운 것 | 핵심 파일 |
|---|---|---|
| [1104_multimodal_RAG](./1104_multimodal_RAG) | PDF에서 텍스트·표·이미지를 나눠 추출, 다중 벡터 검색 구조 | `01_데이터추출__연습본.ipynb`, `unstructured_parser.py`, `src/` |
| [1105_multimodal_VLM](./1105_multimodal_VLM) | VLM으로 표·이미지 요약 만들기 | `02_요약생성_학습.ipynb` |
| [1106_multimodal](./1106_multimodal) | 요약을 임베딩해 최종 RAG 체인 완성 | `03_임베딩_최종체인_연습.ipynb` |
| [1111_streamlit_assistant](./1111_streamlit_assistant) | 패션 RAG를 Streamlit 웹 앱으로 | `app.py`, `fashion_rag_core.py` |

- 원본 PDF, 데이터셋 이미지, 벡터 DB는 넣지 않았습니다. 노트북은 실행 결과를 지운 상태입니다.
- 이 흐름을 발전시킨 결과물: [fashionRAG-assistant](https://github.com/rohdonggyun-lab/fashionRAG-assistant), [multimodal-rag](https://github.com/rohdonggyun-lab/multimodal-rag)
