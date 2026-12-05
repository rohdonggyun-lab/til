class MultiVectorRetriever:
    """텍스트, 표, 이미지 벡터를 함께 검색하는 다중 벡터 검색기 스켈레톤."""

    def __init__(self, vectorstore=None):
        self.vectorstore = vectorstore

    def retrieve(self, query: str, k: int = 5):
        if self.vectorstore is None:
            return []
        return self.vectorstore.similarity_search(query, k=k)
