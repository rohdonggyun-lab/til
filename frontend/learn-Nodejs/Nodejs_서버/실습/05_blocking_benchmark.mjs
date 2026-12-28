import http from 'node:http';
import { setTimeout as sleep } from 'node:timers/promises';

const PORT = process.env.PORT ?? 3000;

const server = http.createServer(async (req, res) => {
    // [TODO 1] /wait — 비동기로 100ms 기다리기
    if (req.url === '/wait') {
        await sleep(100);
        return res.end('waited');
    }

    // [TODO 2] /block — CPU 를 100ms 붙잡기
    if (req.url === '/block') {
        const start = Date.now();
        while (Date.now() - start < 100) {}
        return res.end('blocked');
    }

    res.statusCode = 404;
    res.end('404');
});

// [TODO 3] 동시 요청 측정 함수 bench
async function bench(path, n) {
    const start = performance.now();
    await Promise.all(Array.from({ length: n }, () =>
        fetch('http://localhost:' + PORT + path).then(r => r.text())));
    return performance.now() - start;
}

server.listen(PORT, async () => {
    if (process.argv.includes('--serve')) {
        console.log('측정용 서버 시작 : http://localhost:' + PORT + '  (/wait · /block)');
        return;
    }
    // [TODO 4] 측정 → 출력 → 서버 종료
    const waitMs = await bench('/wait', 20);
    const blockMs = await bench('/block', 20);
    console.log('/wait  20건 동시 요청 : ' + (waitMs < 500 ? '0.5초 미만' : '0.5초 이상') + ' — 기다리는 동안 다른 요청을 처리');
    console.log('/block 20건 동시 요청 : ' + (blockMs >= 1500 ? '1.5초 이상' : '1.5초 미만') + ' — 요청이 한 줄로 서서 차례를 기다림');
    console.log('결론 : 싱글 스레드 서버에서는 CPU 를 오래 붙잡는 동기 코드를 피한다');
    console.error('(참고 : 실제 측정값 /wait ' + Math.round(waitMs) + 'ms · /block ' + Math.round(blockMs) + 'ms)');

    server.close();
});
