from src.generation.answer_chain import AnswerChain
from src.retrieval.multi_vector_retriever import MultiVectorRetriever


def build_rag_pipeline():
    """비즈니스 로직을 연결하는 조립용 함수."""
    retriever = MultiVectorRetriever(vectorstore=None)
    answer_chain = AnswerChain(llm=None)
    return {"retriever": retriever, "answer_chain": answer_chain}
