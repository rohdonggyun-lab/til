from pathlib import Path


def split_pdf_blocks(text: str, chunk_size: int = 800, overlap: int = 100) -> list[str]:
    """텍스트를 chunk 단위로 나누는 함수 스켈레톤."""
    chunks = []
    start = 0
    while start < len(text):
        end = min(start + chunk_size, len(text))
        chunks.append(text[start:end])
        start += chunk_size - overlap
    return chunks


def list_pdf_files(data_dir: str | Path) -> list[Path]:
    data_dir = Path(data_dir)
    return sorted(p for p in data_dir.glob("*.pdf"))
