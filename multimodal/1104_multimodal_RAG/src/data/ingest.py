from __future__ import annotations

from pathlib import Path

import fitz

try:
    from unstructured.partition.pdf import partition_pdf
except ImportError as exc:  # pragma: no cover - runtime dependency check
    raise ImportError(
        "unstructured 패키지가 설치되지 않았습니다. 'pip install unstructured[all-docs]' 를 실행하세요."
    ) from exc


def _normalize_text(value: str | None) -> str:
    if value is None:
        return ""
    return " ".join(value.split())


def _safe_metadata(element) -> dict:
    metadata = getattr(element, "metadata", None)
    if metadata is None:
        return {}
    return {key: getattr(metadata, key, None) for key in dir(metadata) if not key.startswith("_")}


def _extract_with_fitz(pdf_path: Path) -> dict:
    """OCR이 불가능할 때 PyMuPDF를 사용해 텍스트/표/이미지를 대체 추출한다."""
    doc = fitz.open(str(pdf_path))
    text_blocks: list[dict] = []
    table_blocks: list[dict] = []
    image_blocks: list[dict] = []

    for page_number, page in enumerate(doc, start=1):
        page_text = _normalize_text(page.get_text())
        if page_text:
            text_blocks.append({
                "page_number": page_number,
                "text": page_text,
                "metadata": {"source": "pymupdf"},
            })

        try:
            tables = page.find_tables()
        except Exception:
            tables = []

        for table in tables:
            try:
                table_data = table.extract()
            except Exception:
                table_data = []

            if isinstance(table_data, list):
                table_lines = [" | ".join(str(cell) for cell in row) for row in table_data]
                table_text = "\n".join(table_lines)
            else:
                table_text = str(table)

            if table_text.strip():
                table_blocks.append({
                    "page_number": page_number,
                    "text": table_text,
                    "metadata": {"source": "pymupdf"},
                })

        for image_index, img in enumerate(page.get_images(full=True), start=1):
            image_blocks.append({
                "page_number": page_number,
                "text": f"Page {page_number} image {image_index}",
                "image_path": None,
                "metadata": {"source": "pymupdf", "image_index": image_index},
            })

    return {
        "pdf_path": str(pdf_path),
        "text_blocks": text_blocks,
        "table_blocks": table_blocks,
        "image_blocks": image_blocks,
        "status": "fallback_pymupdf",
    }


def extract_pdf_elements(pdf_path: str | Path) -> dict:
    """PDF 문서를 텍스트, 표, 이미지 요소로 나눠서 추출한다.

    먼저 Unstructured의 partition_pdf() 로 구조를 추출하고,
    OCR/Tesseract가 없는 환경에서는 PyMuPDF fallback으로 안정적으로 동작한다.
    """
    pdf_path = Path(pdf_path)
    if not pdf_path.exists():
        raise FileNotFoundError(f"PDF 파일을 찾을 수 없습니다: {pdf_path}")

    try:
        try:
            elements = partition_pdf(
                filename=str(pdf_path),
                strategy="hi_res",
                infer_table_structure=True,
                extract_images_in_pdf=True,
            )
        except TypeError:
            elements = partition_pdf(
                filename=str(pdf_path),
                infer_table_structure=True,
                extract_images_in_pdf=True,
            )
    except Exception:
        return _extract_with_fitz(pdf_path)

    text_blocks: list[dict] = []
    table_blocks: list[dict] = []
    image_blocks: list[dict] = []

    for element in elements:
        text = _normalize_text(getattr(element, "text", None) or str(element))
        if not text:
            continue

        category = getattr(element, "category", None) or getattr(element, "type", None) or type(element).__name__
        category_name = str(category).lower()
        metadata = _safe_metadata(element)
        page_number = metadata.get("page_number")

        record = {
            "page_number": page_number,
            "text": text,
            "metadata": metadata,
        }

        if "table" in category_name:
            table_blocks.append(record)
        elif "image" in category_name:
            image_blocks.append({
                **record,
                "image_path": metadata.get("image_path"),
            })
        elif category_name in {
            "narrativetext",
            "listitem",
            "title",
            "uncategorizedtext",
            "tableofcontents",
            "header",
            "footer",
            "address",
            "checklistitem",
        } or "text" in category_name:
            text_blocks.append(record)
        else:
            text_blocks.append(record)

    return {
        "pdf_path": str(pdf_path),
        "text_blocks": text_blocks,
        "table_blocks": table_blocks,
        "image_blocks": image_blocks,
        "status": "ok",
    }


def extract_pdf_directory(pdf_dir: str | Path) -> list[dict]:
    """디렉터리 안의 모든 PDF를 순회해 추출 결과를 반환한다."""
    pdf_dir = Path(pdf_dir)
    if not pdf_dir.exists():
        raise FileNotFoundError(f"PDF 디렉터리를 찾을 수 없습니다: {pdf_dir}")

    results: list[dict] = []
    for pdf_path in sorted(pdf_dir.glob("*.pdf")):
        results.append(extract_pdf_elements(pdf_path))
    return results
