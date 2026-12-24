/*
 =====================================================================
  [비동기 04 · 구조 외우기] Promise 와 then 체이닝
 =====================================================================
  PART 1  개념과 원리        읽기
  PART 2  자주 나오는 구조 5개   보고 → 따라 쓰기
  PART 3  직접 풀기 6문제      주석 보고 쓰기 (힌트 1 → 2 → 3단계)

  ▶ 실행 : node 04_promise_drill.mjs     (쓸 때마다 실행하면 자동으로 채점됩니다)
  ▶ 힌트 숨기기 : VS Code 에서 Ctrl+K 누르고 Ctrl+8  → 힌트가 모두 접힙니다
                막히면 줄 번호 옆 화살표(>)를 눌러 1단계부터 하나씩 펼치세요
*/

const delay = (ms, value) => new Promise(resolve => setTimeout(() => resolve(value), ms));


// =====================================================================
//  PART 1. 개념과 원리
// =====================================================================
/*
  1) Promise 는 카페 "진동벨"이다
     주문하면 커피 대신 진동벨을 먼저 받는다. 커피(값)는 나중에 온다.

       pending   (대기)  벨을 받고 기다리는 중
       fulfilled (이행)  resolve(값)   → then 이 값을 받는다
       rejected  (거부)  reject(오류)  → catch 가 오류를 받는다

  2) 왜 필요한가?
     setTimeout 은 결과를 return 해 주지 않는다.

       const v = setTimeout(() => '커피', 100);   // v 는 '커피'가 아니라 타이머 객체

     그래서 "나중에 값이 들어올 상자(Promise)"를 먼저 return 하고, 값은 then 으로 꺼낸다.

  3) then 은 항상 "새 Promise"를 돌려준다. 그래서 .then().then() 으로 이어진다.
     다음 then 이 무엇을 받는지는 앞 then 의 return 이 결정한다. ★ 가장 중요 ★

       앞 then 에서               다음 then 이 받는 것
       ─────────────────────     ──────────────────────────────
       return 값                 그 값
       return Promise            그 Promise 가 끝날 때까지 기다린 뒤의 결과
       return 없음               undefined   (기다려 주지도 않는다)

  4) 화살표 함수에서 return 이 사라지는 경우

       x => x + 1                중괄호 없음 : 자동으로 return
       x => { return x + 1; }    중괄호 있음 : return 을 직접 써야 한다
       x => { x + 1; }           ✗ undefined

  5) then 에는 "함수"를 넘긴다. 실행한 결과를 넘기지 않는다.

       .then(pay)                ✓ 나중에 실행해 줘 (앞의 값이 pay 의 인자로 들어간다)
       .then(() => pay(order))   ✓ 나중에 실행해 줘 (인자를 내가 정한다)
       .then(pay(order))         ✗ 앞 단계를 기다리지 않고 지금 바로 실행된다
*/


// =====================================================================
//  PART 2. 자주 나오는 구조 5개 — 위의 구조를 보고 따라 쓰기
//          익숙해지면 구조를 가리고 다시 써 보세요
// =====================================================================

// ── 구조 1. 기다렸다가 값을 주는 함수 ────────────────────────────────
//      const 이름 = (ms, value) => new Promise(resolve => setTimeout(() => resolve(value), ms));
//    읽는 법 : "Promise 를 만들어 돌려준다. ms 뒤에 resolve 로 value 를 넣는다."
//
// ✏️ delay 와 똑같이 동작하는 wait 를 만드세요 (delay 를 쓰지 말고 new Promise 로)
const wait = (ms, value) => {
    // 여기에 작성
};


// ── 구조 2. 기다린 뒤 일하고, 정보를 추가해 넘기는 함수 ──────────────
//      const 이름 = 입력 => delay(100).then(() => {
//          할 일;
//          return { ...입력, 새속성: 값 };
//      });
//    읽는 법 : "100ms 기다린 다음, 일하고, 원래 정보에 새 정보를 붙여 넘긴다."
//
// ✏️ 30ms 뒤 menu 에 price: 4500 을 추가한 새 객체를 넘기세요
const addPrice = menu => {
    // 여기에 작성
};


// ── 구조 3. 단계를 순서대로 잇는 함수 ────────────────────────────────
//      function 이름(입력) {
//          return 첫단계(입력).then(둘째단계).then(셋째단계);
//      }
//    읽는 법 : "첫 단계만 직접 실행하고, 나머지는 함수 이름만 넘긴다."
//
// ✏️ grind → brew → serve 순서로 이으세요
const grind = bean => delay(30, bean + ' 갈기');
const brew  = text => delay(30, text + ' → 내리기');
const serve = text => delay(30, text + ' → 완성');
function makeCoffee(bean) {
    // 여기에 작성
}


// ── 구조 4. then 안에서 값을 바꿔 넘기기 ─────────────────────────────
//      return Promise.resolve(시작값)
//          .then(v => v + 1)                 일반 값 return
//          .then(v => delay(100, v * 10));   Promise return (끝날 때까지 기다림)
//
// ✏️ n 에서 시작 → 5 더하기 → 30ms 뒤 2배 (n 이 10 이면 30)
function addAndDouble(n) {
    // 여기에 작성
}


// ── 구조 5. 내가 정한 인자로 다음 함수 부르기 ────────────────────────
//      return 앞단계().then(() => 다음함수(인자));
//    읽는 법 : "앞 단계의 값은 필요 없고, 내 인자로 실행하고 싶다."
//
// ✏️ openShop() 이 끝난 뒤 greet(name) 을 실행하세요
const openShop = () => delay(30, '문 열림');
const greet = name => delay(30, name + '님 어서오세요');
function welcome(name) {
    // 여기에 작성
}


// =====================================================================
//  PART 3. 직접 풀기 — 영화 예매 (좌석 확인 → 결제 → 티켓 발급)
//          문제 3은 1·2를, 문제 6은 1~5를 먼저 풀어야 통과합니다
// =====================================================================
const movies = { '인터스텔라': 12000, '토이스토리': 9000 };
const myBooking = { id: 101, user: 'dg', movie: '인터스텔라', seats: 2 };
const getMember = name => delay(30, { name, point: 500 });
const getPointText = member => delay(30, member.name + '님 포인트 : ' + member.point);


// ── 문제 1. checkSeat(booking) ★☆☆ ──────────────────────────────────
//    50ms 뒤에
//      ① '[좌석] 확인 : 인터스텔라 2석' 출력
//      ② booking 에 total(1석 가격 × 좌석 수)을 추가한 새 객체를 넘긴다
//
// #region 💡 힌트 1 : 방향
//    구조 2 와 같은 모양이다. 가격은 movies 에서 영화 이름으로 찾는다.
// #endregion
// #region 💡 힌트 2 : 뼈대
//    const checkSeat = booking => delay(____).then(() => {
//        console.log(____);
//        const total = movies[____] * ____;
//        return { ...____, ____ };
//    });
// #endregion
// #region 💡 힌트 3 : 정답
//    const checkSeat = booking => delay(50).then(() => {
//        console.log('[좌석] 확인 : ' + booking.movie + ' ' + booking.seats + '석');
//        const total = movies[booking.movie] * booking.seats;
//        return { ...booking, total };
//    });
// #endregion
const checkSeat = booking => {
    // 여기에 작성
};


// ── 문제 2. payTicket(booking) · issueTicket(booking) ★☆☆ ───────────
//    payTicket   : 50ms 뒤 '[결제] 승인 : 24000원' 출력 (금액은 booking.total)
//                  → booking 에 paid: true 를 추가한 새 객체를 넘긴다
//    issueTicket : 50ms 뒤 'dg님 예매 완료 (T-101)' 문자열을 넘긴다 (번호는 booking.id, 출력은 하지 않는다)
//
// #region 💡 힌트 1 : 방향
//    payTicket 은 문제 1 과 같은 모양이다.
//    issueTicket 은 할 일 없이 값만 넘긴다. delay 의 두 번째 인자가 바로 "넘길 값"이다.
// #endregion
// #region 💡 힌트 2 : 뼈대
//    const payTicket = booking => delay(____).then(() => {
//        console.log(____);
//        return { ____, ____ };
//    });
//    const issueTicket = booking => delay(____, ____);
// #endregion
// #region 💡 힌트 3 : 정답
//    const payTicket = booking => delay(50).then(() => {
//        console.log('[결제] 승인 : ' + booking.total + '원');
//        return { ...booking, paid: true };
//    });
//    const issueTicket = booking => delay(50, booking.user + '님 예매 완료 (T-' + booking.id + ')');
// #endregion
const payTicket = booking => {
    // 여기에 작성
};
const issueTicket = booking => {
    // 여기에 작성
};


// ── 문제 3. bookTicket(booking) ★★☆ ─────────────────────────────────
//    좌석 확인 → 결제 → 티켓 발급을 이어서 return
//
// #region 💡 힌트 1 : 방향
//    구조 3 이다. 첫 함수만 괄호를 붙여 실행하고, 나머지는 이름만 넘긴다.
// #endregion
// #region 💡 힌트 2 : 뼈대
//    function bookTicket(booking) {
//        ____ checkSeat(____).then(____).then(____);
//    }
// #endregion
// #region 💡 힌트 3 : 정답
//    function bookTicket(booking) {
//        return checkSeat(booking).then(payTicket).then(issueTicket);
//    }
// #endregion
function bookTicket(booking) {
    // 여기에 작성
}


// ── 문제 4. showPoint(name) ★★☆ ─────────────────────────────────────
//    아래 코드는 then 안에 then 이 들어간 중첩이다.
//    중첩 없이 한 줄로 잇고, 포인트 문구를 넘기는 Promise 를 return 하도록 고치세요 (출력은 하지 않는다)
//
// #region 💡 힌트 1 : 방향
//    getPointText 는 Promise 를 돌려준다. then 에서 Promise 를 return 하면 다음으로 결과가 넘어간다.
// #endregion
// #region 💡 힌트 2 : 뼈대
//    function showPoint(name) {
//        return getMember(____).then(____);
//    }
// #endregion
// #region 💡 힌트 3 : 정답
//    function showPoint(name) {
//        return getMember(name).then(getPointText);
//    }
// #endregion
function showPoint(name) {
    getMember(name).then(member => {
        getPointText(member).then(text => {
            console.log(text);
        });
    });
}


// ── 문제 5. sendTicket(booking) 버그 찾기 ★★☆ ───────────────────────
//    '문자 발송 : T-101' 을 넘겨야 하는데 undefined 가 넘어간다. 고치세요
//
// #region 💡 힌트 1 : 방향
//    PART 1 의 4) 를 다시 보자. 화살표 함수에 중괄호가 있다.
// #endregion
// #region 💡 힌트 2 : 뼈대
//    .then(b => {
//        ____ delay(30, '문자 발송 : T-' + b.id);
//    });
// #endregion
// #region 💡 힌트 3 : 정답
//    function sendTicket(booking) {
//        return delay(30, booking).then(b => {
//            return delay(30, '문자 발송 : T-' + b.id);
//        });
//    }
// #endregion
function sendTicket(booking) {
    return delay(30, booking).then(b => {
        delay(30, '문자 발송 : T-' + b.id);
    });
}


// ── 문제 6. runAll(booking) 전부 잇기 ★★★ ───────────────────────────
//    하나의 체인으로 이어서 return 하세요. 각 단계의 결과는 console.log 로 출력합니다
//      bookTicket(booking) → 출력 → showPoint(booking.user) → 출력
//      → sendTicket(booking) → 출력 → 마지막에 '체인 끝' 을 넘긴다
//    출력 순서
//      [좌석] 확인 : 인터스텔라 2석
//      [결제] 승인 : 24000원
//      dg님 예매 완료 (T-101)
//      dg님 포인트 : 500
//      문자 발송 : T-101
//
// #region 💡 힌트 1 : 방향
//    출력은 .then(console.log) 로 충분하다.
//    showPoint 와 sendTicket 은 앞의 값이 아니라 내가 정한 인자가 필요하다 → 구조 5
// #endregion
// #region 💡 힌트 2 : 뼈대
//    function runAll(booking) {
//        return bookTicket(booking)
//            .then(console.log)
//            .then(() => ____(____))
//            .then(____)
//            .then(() => ____(____))
//            .then(____)
//            .then(() => ____);
//    }
// #endregion
// #region 💡 힌트 3 : 정답
//    function runAll(booking) {
//        return bookTicket(booking)
//            .then(console.log)
//            .then(() => showPoint(booking.user))
//            .then(console.log)
//            .then(() => sendTicket(booking))
//            .then(console.log)
//            .then(() => '체인 끝');
//    }
// #endregion
function runAll(booking) {
    // 여기에 작성
}


// =====================================================================
//  채점 코드 (수정하지 않습니다) — 넘어온 값만 채점합니다. 출력 문구는 눈으로 비교하세요
// =====================================================================
import { inspect, isDeepStrictEqual } from 'node:util';

async function check(title, run, expected) {
    try {
        const result = run();
        if (!(result instanceof Promise)) return console.log('⬜ ' + title + ' : 아직 Promise 를 return 하지 않습니다');
        const actual = await Promise.race([result, delay(1000, '1초가 지나도 끝나지 않음 (resolve 를 불렀나요?)')]);
        if (isDeepStrictEqual(actual, expected)) return console.log('✅ ' + title);
        console.log('❌ ' + title + '\n     기대한 값 : ' + inspect(expected) + '\n     넘어온 값 : ' + inspect(actual));
    } catch (err) {
        console.log('❌ ' + title + ' : 오류 발생 → ' + err.message);
    }
}

const start = Date.now();
const paidBooking = { ...myBooking, total: 24000 };

console.log('--- PART 2 구조 따라 쓰기 ---');
await check('구조 1 wait', () => wait(50, '도착')?.then(v => (Date.now() - start >= 45 ? v : '기다리지 않고 바로 도착함')), '도착');
await check('구조 2 addPrice', () => addPrice({ name: '라떼' }), { name: '라떼', price: 4500 });
await check('구조 3 makeCoffee', () => makeCoffee('원두'), '원두 갈기 → 내리기 → 완성');
await check('구조 4 addAndDouble', () => addAndDouble(10), 30);
await check('구조 5 welcome', () => welcome('dg'), 'dg님 어서오세요');

console.log('--- PART 3 직접 풀기 ---');
await check('문제 1 checkSeat', () => checkSeat(myBooking), paidBooking);
await check('문제 2 payTicket', () => payTicket(paidBooking), { ...paidBooking, paid: true });
await check('문제 2 issueTicket', () => issueTicket(myBooking), 'dg님 예매 완료 (T-101)');
await check('문제 3 bookTicket', () => bookTicket(myBooking), 'dg님 예매 완료 (T-101)');
await check('문제 4 showPoint', () => showPoint('dg'), 'dg님 포인트 : 500');
await check('문제 5 sendTicket', () => sendTicket(myBooking), '문자 발송 : T-101');
await check('문제 6 runAll', () => runAll(myBooking), '체인 끝');
