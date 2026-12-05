class AnswerChain:
    """검색 결과를 바탕으로 최종 답변을 생성하는 체인 스켈레톤."""

    def __init__(self, llm=None):
        self.llm = llm

    def generate(self, query: str, context: list[str]) -> str:
        if self.llm is None:
            return "LLM이 연결되지 않았습니다. 질문과 검색 결과를 기반으로 답변을 생성할 수 있도록 설정을 추가하세요."
        return self.llm.invoke({"query": query, "context": context})
