import json
import os
import time
from pathlib import Path

from dotenv import load_dotenv
from unstructured_client import UnstructuredClient
from unstructured_client.models.operations import (
    CreateJobRequest,
    DownloadJobOutputRequest,
    GetJobRequest,
)
from unstructured_client.models.shared import BodyCreateJob, InputFiles


PROJECT_ROOT = Path(__file__).resolve().parents[1]
PDF_PATH = PROJECT_ROOT / "data" / "sample.pdf"
OUTPUT_DIR = PROJECT_ROOT / "data" / "parsed"
POLL_INTERVAL_SECONDS = 5
JOB_TIMEOUT_SECONDS = 900


def main() -> None:
    load_dotenv(PROJECT_ROOT / ".env")

    api_key = os.getenv("UNSTRUCTURED_API_KEY")
    api_url = os.getenv("UNSTRUCTURED_API_URL")
    if not api_key or not api_url:
        raise RuntimeError(
            "UNSTRUCTURED_API_KEY와 UNSTRUCTURED_API_URL을 프로젝트 .env에 설정하세요."
        )
    if not PDF_PATH.is_file():
        raise FileNotFoundError(f"PDF 파일을 찾을 수 없습니다: {PDF_PATH}")

    client = UnstructuredClient(api_key_auth=api_key, server_url=api_url)

    with PDF_PATH.open("rb") as pdf_file:
        create_response = client.jobs.create_job(
            request=CreateJobRequest(
                body_create_job=BodyCreateJob(
                    request_data=json.dumps(
                        {
                            "job_nodes": [
                                {
                                    "name": "Partitioner",
                                    "type": "partition",
                                    "subtype": "vlm",
                                    "settings": {
                                        "is_dynamic": True,
                                        "allow_fast": True,
                                    },
                                }
                            ]
                        }
                    ),
                    input_files=[
                        InputFiles(
                            content=pdf_file,
                            file_name=PDF_PATH.name,
                            content_type="application/pdf",
                        )
                    ],
                )
            )
        )

    job = create_response.job_information
    if job is None:
        raise RuntimeError("Unstructured API가 생성된 작업 정보를 반환하지 않았습니다.")

    print(f"작업 생성: {job.id} (상태: {job.status})")
    deadline = time.monotonic() + JOB_TIMEOUT_SECONDS

    while True:
        response = client.jobs.get_job(request=GetJobRequest(job_id=job.id))
        job = response.job_information
        if job is None:
            raise RuntimeError("Unstructured API가 작업 상태를 반환하지 않았습니다.")

        status = getattr(job.status, "value", job.status)
        status = str(status).upper()
        print(f"작업 상태: {status}")

        if status == "COMPLETED":
            break
        if status in {"FAILED", "STOPPED", "REJECTED"}:
            raise RuntimeError(
                f"PDF 파싱 작업이 실패했습니다: {status}; "
                f"{getattr(job, 'reason', None) or '상세 사유 없음'}"
            )
        if time.monotonic() >= deadline:
            raise TimeoutError(
                f"{JOB_TIMEOUT_SECONDS}초 안에 PDF 파싱 작업이 완료되지 않았습니다."
            )
        time.sleep(POLL_INTERVAL_SECONDS)

    output_files = job.output_node_files or []
    if not output_files:
        raise RuntimeError("작업은 완료됐지만 다운로드할 파싱 결과가 없습니다.")

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    for index, output_file in enumerate(output_files, start=1):
        response = client.jobs.download_job_output(
            request=DownloadJobOutputRequest(
                job_id=job.id,
                file_id=output_file.file_id,
                node_id=output_file.node_id,
            )
        )
        output_path = OUTPUT_DIR / f"{PDF_PATH.stem}_{index}.json"
        with output_path.open("w", encoding="utf-8") as result_file:
            json.dump(response.any, result_file, ensure_ascii=False, indent=2, default=str)
        print(f"파싱 결과 저장: {output_path}")


if __name__ == "__main__":
    main()
