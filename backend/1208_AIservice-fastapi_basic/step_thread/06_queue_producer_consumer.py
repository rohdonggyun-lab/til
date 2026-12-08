# =====================================================================
#  [쓰레드 06] Queue — 생산자 · 소비자 패턴 
# =====================================================================
#  📌 생산자가 주문을 요리사별 큐에 순서대로 배정하고, 요리사 3명이 처리
#
#  📚 작업 순서 : TODO 1 → 4
#  ▶ 실행 : python 06_queue_producer_consumer.py
#  ✅ 완성 기준 : 주문 9개 처리 · 약 0.9초 · 요리사 3명이 3개씩 나눠 처리
# =====================================================================
import queue
import threading
import time

orders_by_chef = [queue.Queue(maxsize=3) for _ in range(3)]
done_log = []
log_lock = threading.Lock()


def cook(order_queue: queue.Queue) -> None:
    """소비자"""
    name = threading.current_thread().name
    while True:
        # TODO 1:
        #   ① order = order_queue.get()     ← 비어 있으면 들어올 때까지 기다림
        #   ② order가 None이면 종료 신호; finally에서 task_done() 후 break
        #   ③ time.sleep(0.3)               ← 요리 시간
        #   ④ with log_lock: done_log.append((order, name))
        #   ⑤ print(f"  🍳 {name}: {order} 완료")
        #   ⑥ order_queue.task_done()       ← 하나 처리 완료; 빠뜨리면 join이 계속 대기
        order = order_queue.get()
        try:
            if order is None:
                break
            time.sleep(0.3)
            with log_lock:
                done_log.append((order, name))
                print(f"{name}: {order} 완료")
        finally:
            order_queue.task_done()



def take_orders() -> None:
    """생산자"""
    # TODO 2: 주문을 요리사별 큐에 순서대로 넣고 접수 메시지 출력
    for i in range(9):
        chef_index = i % len(orders_by_chef)
        order = f"주문{i+1}"
        orders_by_chef[chef_index].put(order)
        print(f"접수: {order} → 요리사{chef_index+1}")


start = time.perf_counter()
# TODO 3: 요리사 쓰레드 3개 생성 (name="요리사1"~"요리사3") 후 start
chefs = [
    threading.Thread(
        target=cook,
        args=(orders_by_chef[i],),
        name=f"요리사{i+1}",
    )
    for i in range(len(orders_by_chef))
]
for chef in chefs:
    chef.start()



take_orders()
# TODO 4:
#   ① 모든 요리사 큐의 join()             ← 주문이 모두 task_done 될 때까지 대기
#   ② 각 요리사 큐에 orders.put(None)      ← 종료 신호
#   ③ 모든 요리사 join()
for order_queue in orders_by_chef:
    order_queue.join()
for order_queue in orders_by_chef:
    order_queue.put(None)
for order_queue in orders_by_chef:
    order_queue.join()
for chef in chefs:
    chef.join()

print(f"\n처리한 주문 {len(done_log)}개  소요 시간 {time.perf_counter() - start:.2f}초")


# ---------------------------------------------------------------------
# 🤔 생각해 보기
#   1) ⑥ task_done()을 빠뜨리면 어떻게 될까?
#   2) 종료 신호(None)를 요리사 수보다 적게 넣으면?
#   3) FastAPI의 쓰레드 풀도 내부적으로 "일을 넣고 → 일꾼이 꺼내 가는" 구조다.
#      ThreadPoolExecutor와 이 예제의 공통점은?
# ---------------------------------------------------------------------


import queue, threading, time

buf: queue.Queue = queue.Queue(maxsize=3)   # 최대 3개까지만 쌓임
t0 = time.perf_counter()
def ts(): return f"{time.perf_counter() - t0:4.1f}s"

def fast_producer():
    for i in range(1, 7):
        buf.put(i)                          # 꽉 차면 자리가 날 때까지 기다림
        print(f"  {ts()} 생산 {i}  (큐 크기 {buf.qsize()})")
    buf.put(None)                           # 종료 신호

def slow_consumer():
    while (item := buf.get()) is not None:  # None 이 나올 때까지 반복
        time.sleep(0.5)                     # 소비가 느림
        print(f"  {ts()}          소비 {item}")

p = threading.Thread(target=fast_producer); c = threading.Thread(target=slow_consumer)
p.start(); c.start(); p.join(); c.join()
