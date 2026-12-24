/*
  [비동기 02] DB·서버 없이 "주문 → 응답" 흉내내기
  · 메모리(배열/객체)가 DB, setTimeout 이 네트워크·DB 지연 역할
  ▶ 실행 : node 02_order_without_server.mjs
*/

const stock = { 아메리카노: 2, 라떼: 1 }; // 가짜 DB(재고)
const orders = [];                        // 가짜 DB(주문 내역)
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

// 가짜 서버: 요청을 받고 일정 시간 뒤 응답을 리턴
async function placeOrder({ item, qty }) {
  await sleep(300); // 네트워크/DB 지연
  if (!(item in stock)) return { status: 404, message: `없는 메뉴: ${item}` };
  if (stock[item] < qty) return { status: 409, message: `재고 부족: ${item} (남은 ${stock[item]})` };

  stock[item] -= qty;
  const order = { id: orders.length + 1, item, qty };
  orders.push(order);
  return { status: 201, message: '주문 완료', order };
}

console.log('주문 요청 3건 전송');
const results = await Promise.all([
  placeOrder({ item: '아메리카노', qty: 1 }), // 성공
  placeOrder({ item: '라떼', qty: 5 }),       // 재고 부족
  placeOrder({ item: '녹차', qty: 1 }),       // 없는 메뉴
]);

results.forEach((res) => console.log(res));
console.log('남은 재고:', stock);
