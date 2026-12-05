# =====================================================================
#  [7.1 실습 05] 종합 과제 — 상품(Product) 관리  
# =====================================================================
#  실습 04의 구조를 그대로 활용해 상품 관리 API를 직접 만들어 보세요.
#
#  📝 과제
#    1) Product 모델 (테이블 이름: products)
#       | 컬럼        | 타입         | 조건
#       | id          | Integer      | 기본 키, 인덱스
#       | name        | String(100)  | NULL 불가, 인덱스
#       | price       | Integer      | NULL 불가
#       | is_sold_out | Boolean      | 기본값 False
#       | created_at  | DateTime     | 기본값 현재 시각 (datetime.now)
#
#    2) API
#       | POST /products/              | 입력 → 201 + ProductOut
#       | GET  /products/?skip=&limit= | 목록 → List[ProductOut]
#       | GET  /products/{product_id}  | 1개 → 없으면 404 "Product not found"
#
#    3) GET /products/search?name=키보드  → 이름에 "키보드"가 들어간 상품 모두 (List)
#       힌트: Product.name.like(f"%{name}%")
#
#    4) 모델에 stock = Column(Integer, default=0)을 추가하고 서버를 재시작하세요.
#       → 테이블에 stock이 생겼나요? /products/ 를 호출하면 어떻게 되나요? 이유와 해결 방법은?
#
#  📌 Pydantic 모델
#    ProductCreate : name(str, 1~100자), price(int, 0 이상), is_sold_out(bool = False)
#    ProductOut    : id, name, price, is_sold_out, created_at(datetime) + from_attributes
#
#  💡 팁: Product(**product.model_dump())  → ProductCreate의 값을 그대로 Product에 넣기
#
#  ▶ 실행 : uvicorn main:app --reload
#  ▶ 확인 : SHOW CREATE TABLE products;  /  SELECT * FROM products;
#
#  ✅ 테스트 데이터 (/docs 에서 입력)
#    {"name": "무선 키보드", "price": 30000}
#    {"name": "기계식 키보드", "price": 89000, "is_sold_out": true}
#    {"name": "마우스", "price": 15000}
#    {"name": "", "price": -1}              → 422 (에러 2개)
#    /products/search?name=키보드           → 2개
# =====================================================================

from datetime import datetime
from typing import List

import os
from dotenv import load_dotenv
from fastapi import Depends, FastAPI, HTTPException
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy import Boolean, Column, DateTime, Integer, String, create_engine
from sqlalchemy.orm import Session, declarative_base, sessionmaker

load_dotenv()
# TODO 1: DATABASE_URL / engine / SessionLocal / Base
DATABASE_URL = os.getnev["DATABASE_URL"]
engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()
# TODO 2: Product 모델
class Product(Base):
    __tablename__ = "products"
    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(100), nullable=False, index=True)
    price = Column(Integer, nullable=False)
    is_sold_out = Column(Boolean, default=False)
    created_at = Column(datetime, default=datetime.now)   


# TODO 3: ProductCreate / ProductOut
class ProductCreate(BaseModel):
    name: str = Field(min_length=1, max_length=100)
    price: int = Field(ge=0)
    is_sold_out: bool = False


class ProductOut(BaseModel):
    id: int
    name: str
    price: int
    is_sold_out: bool = False
    created_at: datetime
    model_config = ConfigDict(from_attributes=True)


# TODO 4: get_db
def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

# TODO 5: create_all + app = FastAPI(...)
app = FastAPI(title="7.1 실습 05 - 상품 관리")

# TODO 6: POST /products/
@app.get("/products/", response_model=ProductCreate)
def create_product(product: ProductCreate, db: Session = Depends(get_db)):
    new_product = Product(productname=product.name, price=product.price)

# TODO 7: GET /products/

# TODO 8: GET /products/search      (선언 순서 주의!)

# TODO 9: GET /products/{product_id}

# ---------------------------------------------------------------------
# 과제 4 답안 작성란
#   - stock 컬럼이 생겼나요?
#   - /products/ 호출 결과는?
#   - 이유:
#   - 해결 방법:
# ---------------------------------------------------------------------
