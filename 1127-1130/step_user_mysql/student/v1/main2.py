# =====================================================================
#  회원 관리 v1 (학생용 템플릿) — main.py 한 파일 + HTML 템플릿
# =====================================================================
#  🎯 목표: 회원가입 / 회원 조회 / 비밀번호 수정 / 회원 탈퇴
#           - DB  : MySQL + PyMySQL (SQLAlchemy 사용 X → SQL 직접 작성)
#           - 보안 : 비밀번호는 bcrypt 해시로 저장
#           - 화면 : templates/ 폴더의 HTML (완성본 제공 — 수정 불필요)
#           - API : /api/users (Postman으로 테스트)
#
#  📁 폴더 구조
#    v1/
#    ├── main.py          
#    ├── requirements.txt
#    └── templates/           ← 완성본 (base / index / signup / detail)
#
#  📚 작업 순서 (위에서 아래로, STEP 번호 순서대로!)
#    STEP 0. 준비      : pip install -r requirements.txt / MySQL 서버 실행 확인
#    STEP 1. DB 접속 정보 작성 → get_connection()
#    STEP 2. 테이블 생성 SQL 작성 → init_db() → 서버 실행해서 테이블 생성 확인
#    STEP 3. bcrypt 함수 2개 작성
#    STEP 4. Pydantic 모델 4개 작성
#    STEP 5. DB 함수 6개 작성 (SQL)
#    STEP 6. 업무 로직 함수 4개 작성
#    STEP 7. JSON API 5개 작성 → Postman 테스트 + MySQL에서 데이터 확인
#    STEP 8. HTML 화면 6개 작성 → 브라우저 테스트
#
#  ✅ 중간 점검 방법
#    - STEP 2 후 : uvicorn main:app --reload 실행 → Workbench에서 SHOW TABLES;
#    - STEP 7 후 : Postman으로 /api/users 테스트 → SELECT * FROM user;
#    - STEP 8 후 : http://127.0.0.1:8000/ 에서 가입 → 상세 → 수정 → 탈퇴
#
#  ▶ 실행 : uvicorn main:app --reload
# =====================================================================

from contextlib import asynccontextmanager
from datetime import datetime
from typing import List
import os
from dotenv import load_dotenv
import bcrypt
import pymysql
from fastapi import FastAPI, Form, HTTPException, Request
from fastapi.responses import RedirectResponse
from fastapi.templating import Jinja2Templates
from pydantic import BaseModel, Field, ValidationError

load_dotenv()

DB_CONFIG = {
   "host"         : os.getenv("DB_HOST", "127.0.0.1")
   ,"port"        : int(os.getenv("DB_PORT", "3306"))
   ,"user"        : os.getenv("DB_USER", "root")
   ,"password"    : os.getenv("DB_PASSWORD")
   ,"database"    : os.getenv("DB_NAME", "fastapi_db")
   ,"charset"     : "utf8mb4"                          #(한글·이모지 저장)
   ,"cursorclass" : pymysql.cursors.DictCursor        #(결과를 dict로 받기)
}


def get_connection():
    return pymysql.connect(**DB_CONFIG)


CREATE_USER_TABLE = """
CREATE TABLE IF NOT EXISTS user (
    id         INT AUTO_INCREMENT PRIMARY KEY,   
    name       VARCHAR(50)  NOT NULL,           
    phone      VARCHAR(13)  NOT NULL UNIQUE,    
    password   VARCHAR(255) NOT NULL,           
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,                              
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP   
)
"""


def init_db():
    config = {k: v for k, v in DB_CONFIG.items() if k != "database"}
    with pymysql.connect(**config) as conn:
        with conn.cursor() as cur:
            cur.execute(
                f"CREATE DATABASE IF NOT EXISTS {DB_CONFIG ['database']} " 
                              "DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci")
        conn.commit()

    with get_connection() as conn:
            with conn.cursor() as cur:
                 cur.execute(CREATE_USER_TABLE)
            conn.commit()

@asynccontextmanager
async def lifespan(app: FastAPI):
    init_db()
    yield

app = FastAPI(title="회원 관리 v1", lifespan=lifespan)
templates = Jinja2Templates(directory="templates")

def hash_password(plain: str) -> str:
    return bcrypt.hashpw(plain.encode("utf-8"), bcrypt.gensalt()).decode("utf-8")


def verify_password(plain: str, hashed: str) -> bool:
    return bcrypt.checkpw(plain.encode("utf-8"), hashed.encode("utf-8"))

PHONE_PATTERN = r"^010-\d{4}-\d{4}$"

class UserCreate(BaseModel):
    name: str = Field(..., min_length=1, max_length=50, examples=["홍길동"])
    phone: str = Field(..., pattern=PHONE_PATTERN, examples=["010-1234-5678"])
    password: str = Field(..., min_length=8, max_length=20, examples=["pass1234"])


class UserOut(BaseModel):
    id: int
    name: str
    phone: str
    created_at: datetime

class PasswordUpdate(BaseModel):
    current_password: str
    new_password: str = Field(..., min_length=8, max_length=20)

class UserDelete(BaseModel):
    password: str


def db_create_user(name: str, phone: str, hashed_pw: str) -> int:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "INSERT INTO user (name, phone, password) VALUES (%s, %s, %s)",
                (name, phone, hashed_pw)
            )
            new_id = cur.lastrowid
        conn.commit()
    return new_id


def db_get_users() -> list:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "SELECT id, name, phone, created_at FROM user ORDER BY id DESC"
            )
            return cur.fetchall()


def db_get_user(user_id: int):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "SELECT id, name, phone, created_at FROM user WHERE id = %s", (user_id,)
            )
            return cur.fetchone()


def db_get_password_hash(user_id: int):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "SELECT password FROM user WHERE id = %s", (user_id,)
            )
            row = cur.fetchone()
        return row["password"] if row else None


def db_update_password(user_id:int, hashed_pw: str) -> None:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "UPDATE user SET password = %s WHERE id = %s", (hashed_pw, user_id,)
            )
            conn.commit()
        

def db_delete_user(user_id: int) -> None:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "DELETE FROM user WHERE id = %s", (user_id,)
            )
            conn.commit()

#------------------------------------------------------------------------------------

def signup(data: UserCreate) -> int:
    try:
        return db_create_user(data.name, data.phone, hash_password(data.password))

    except pymysql.err.IntegrityError:
        raise HTTPException(status_code=409, detail='이미 가입된 휴대폰 번호입니다.')

        
def check_password(user_id: int, password: str) -> None:
    hashed = db_get_password_hash(user_id)
    if hashed is None:
        raise HTTPException(status_code=404, detail='가입하지 않은 회원입니다.')
    if not verify_password(password, hashed):
        raise HTTPException(status_code=401, detail='비밀번호가 다릅니다.')


def change_password(user_id: int, current_pw: str, new_pw: str) -> None:
    if current_pw == new_pw:
        raise HTTPException(status_code=400, detail='새 비밀번호와 현재 비밀번호가 같습니다.')
    check_password(user_id, current_pw)
    db_update_password(user_id, hash_password(new_pw))


def withdraw(user_id: int, password: str) -> None:
    check_password(user_id, password)
    db_delete_user(user_id)


#------------------------------------------------------------------------------------


@app.post("/api/users", response_model=UserOut, status_code=201)
def api_signup(user: UserCreate):
    new_id = signup(user)
    return db_get_user(new_id)


@app.get("/api/users", response_model=List[UserOut])
def api_get_users():
    return db_get_users()


@app.get("/api/users/{user_id}", response_model=UserOut)
def api_get_user(user_id: int):
    user = db_get_user(user_id)
    if user is None:
         raise HTTPException(status_code=404, detail=f"{user_id}번 회원을 찾을 수 없습니다.")
    return user


@app.put("/api/users/{user_id}/password")
def api_change_password(user_id: int, body: PasswordUpdate):
    change_password(user_id, body.current_password, body.new_password)
    return {"message" : "비밀번호가 변경되었습니다."}


@app.delete("/api/users/{user_id}")
def api_withdraw(user_id: int, body: UserDelete):
    withdraw(user_id, body.password)
    return {"message": "회원탈퇴 완료"}


#------------------------------------------------------------------------------------


MESSAGES = {
    "signup" : "회원가입이 완료되었습니다."
    ,"deleted" : "회원 탈퇴가 완료되었습니다."
    ,"password" : "비밀번호가 변경되었습니다."
    ,
}

FIELD_EORROS = {
    "name" : "이름은 1~50자로 입력하세요."
    ,"phone" : "휴대폰 번호는 010-1234-5678 형식으로 입력하세요."
    ,"password" : "비밀번호는 8~20자로 입력하세요."
    ,"new_password" : "새 비밀번호는 8~20자로 입력하세요."
    ,
}


def validation_message(e: ValidationError) -> str:
    """Pydantic 검증 에러 -> 화면에 보여줄 한글 메시지 (완서본 제공)"""
    field = e.errors()[0]["loc"][0]
    return FIELD_EORROS.get(field, "입력값을 확인하세요.")


@app.get("/")
def page_index(request: Request, msg:str = ""):
    return templates.TemplateResponse(request, "index.html"
                               , {"users": db_get_users(), "msg": MESSAGES.get(msg, "")})

@app.get("/signup")
def page_signup_form(request: Request):
    return templates.TemplateResponse(request, "signup.html", {"error": "", "form": {}})


@app.post("/signup")
def page_signup(
    request: Request,
    name: str = Form(...),
    phone: str = Form(...),
    password: str = Form(...),
):
    form = {"name": name, "phone": phone}
    try: signup(UserCreate(name=name, phone=phone, password=password))
    except ValidationError as e:
        return templates.TemplateResponse(
            request, "signup.html", {"error" : validation_message(e), "form":form}
        )

    except HTTPException as e:
        return templates.TemplateResponse(
            request, "signup.html", {"error": e.detail, "form": form}, status_code=e.status_code
        )

    return RedirectResponse("/?msg=signup", status_code=303)



def render_detail(request: Request, user_id: int, msg: str = "", error: str = "", status_code: int = 200):
    user = db_get_user(user_id)
    if user is None:
        raise HTTPException(status_code=404, detail='존재하지 않는 회원입니다.')
    return templates.TemplateResponse(request, "detail.html", {"user": user, "msg":msg, "error":error}, status_code=status_code)


@app.get("/users/{user_id}")
def page_detail(request: Request, user_id: int, msg: str = ""):
    return render_detail(request, user_id, msg=MESSAGES.get(msg, ""))

@app.post("/users/{user_id}/password")
def page_change_password(
    request: Request,
    user_id: int,
    current_password: str = Form(...),
    new_password: str = Form(...),
):
    try:
        body = PasswordUpdate(current_password=current_password, new_password=new_password)
        change_password(user_id, body.current_password, body.new_password)
    except ValidationError as e:
        return render_detail(request, user_id, error=validation_message(e), status_code=400)
    except HTTPException as e:
        if e.status_code == 404:
            raise
        return render_detail(request, user_id, error=e.detail, status_code=e.status_code)
    return RedirectResponse(f"/users/{user_id}?msg=password", status_code=303)


@app.post("/users/{user_id}/delete")
def page_withdraw(request: Request, user_id: int, password: str = Form(...)):
    try:
        withdraw(user_id, password)
    except HTTPException as e:
        if e.status_code == 404:
            raise
        return render_detail(request, user_id, error=e.detail, status_code=e.status_code)
    return RedirectResponse("/?msg=deleted", status_code=303)
