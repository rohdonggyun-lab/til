from src.pipeline.rag_pipeline import build_rag_pipeline


def test_pipeline_builds():
    pipeline = build_rag_pipeline()
    assert "retriever" in pipeline
    assert "answer_chain" in pipeline
