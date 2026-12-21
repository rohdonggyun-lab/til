const STORAGE_KEY = 'library-books';
const SEED = [
    { id: 1, title: '모던 자바스크립트 Deep Dive', author: '이웅모' },
    { id: 2, title: '자바스크립트 완벽 가이드', author: '데이비드 플래너건' },
    { id: 3, title: '클린 코드', author: '로버트 C. 마틴' },
    { id: 4, title: '리팩터링 2판', author: '마틴 파울러' }
];
const $ = id => document.getElementById(id);

// 사용자 입력을 innerHTML 에 넣기 전에 < > & " ' 를 안전한 문자로 바꾼다 (XSS 방지)
const escapeHtml = text => String(text).replace(/[&<>"']/g, ch => ({
    '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
}[ch]));

// =====================================================================
// Book : 책 한 권의 데이터
// =====================================================================
class Book {
    constructor({ id, title, author, borrower = null }) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.borrower = borrower;
    }

    get isBorrowed() {
        return this.borrower !== null;
    }
}

// =====================================================================
// Library : 책 목록을 다루는 규칙
// =====================================================================
class Library {
    constructor(key) {
        this.key = key;
        this.books = this.load();
    }

    load() {
        try {
            const saved = JSON.parse(localStorage.getItem(this.key) ?? 'null');
            return (saved ?? SEED).map(data => new Book(data));
        } catch {
            // 저장된 값이 깨져 있으면(JSON 형식 아님) 처음 데이터로 시작
            return SEED.map(data => new Book(data));
        }
    }

    save() {
        localStorage.setItem(this.key, JSON.stringify(this.books));
    }

    find(id) {
        return this.books.find(b => b.id === id);
    }

    add(rawTitle, rawAuthor) {
        const title = rawTitle.trim();
        const author = rawAuthor.trim();
        if (!title || !author) return '제목과 저자를 입력하세요';
        if (this.books.some(b => b.title === title)) return '이미 등록된 도서입니다';

        const nextId = Math.max(0, ...this.books.map(b => b.id)) + 1;
        this.books.push(new Book({ id: nextId, title, author }));
        this.save();
        return '등록 완료 : ' + title;
    }

    borrow(id, rawName) {
        const book = this.find(id);
        const name = rawName.trim();
        if (!book) return '도서를 찾을 수 없습니다';
        if (!name) return '대출자 이름을 입력하세요';
        if (book.isBorrowed) return '이미 대출 중인 도서입니다';

        book.borrower = name;
        this.save();
        return '대출 완료 : ' + book.title + ' → ' + name;
    }

    giveBack(id) {
        const book = this.find(id);
        if (!book) return '도서를 찾을 수 없습니다';
        if (!book.isBorrowed) return '대출 중인 도서가 아닙니다';

        book.borrower = null;
        this.save();
        return '반납 완료 : ' + book.title;
    }

    search(keyword) {
        const k = keyword.trim().toLowerCase();
        return this.books.filter(b => (b.title + ' ' + b.author).toLowerCase().includes(k));
    }

    get stats() {
        const total = this.books.length;
        const borrowed = this.books.filter(b => b.isBorrowed).length;
        return { total, borrowed, available: total - borrowed };
    }

    reset() {
        localStorage.removeItem(this.key);
        this.books = this.load();
        return '초기화 완료';
    }
}

// =====================================================================
// 화면
// =====================================================================
const library = new Library(STORAGE_KEY);

// 책 한 권 → <li> HTML
function bookItem(book) {
    const action = book.isBorrowed
        ? `<span class="borrowed">대출 중 (${escapeHtml(book.borrower)})</span>
           <button data-action="return" data-id="${book.id}">반납</button>`
        : `<button data-action="borrow" data-id="${book.id}">대출</button>`;

    return `
        <li>
            <div class="info">
                <div>${escapeHtml(book.title)}</div>
                <div class="author">${escapeHtml(book.author)}</div>
            </div>
            ${action}
        </li>`;
}

function render() {
    const list = library.search($('keyword').value);
    $('book-list').innerHTML = list.map(bookItem).join('');

    const { total, borrowed, available } = library.stats;
    $('stats').textContent = `전체 ${total}권 · 대출 중 ${borrowed}권 · 대출 가능 ${available}권`;
}

function show(message) {
    $('message').textContent = message;
    render();
}

// =====================================================================
// 이벤트
// =====================================================================
$('book-form').addEventListener('submit', e => {
    e.preventDefault();
    const result = library.add($('title').value, $('author').value);
    if (result.startsWith('등록 완료')) e.target.reset();   // 폼 안의 입력창을 한 번에 비움
    show(result);
});

$('keyword').addEventListener('input', render);

$('book-list').addEventListener('click', e => {
    // closest : 버튼 안쪽 요소를 눌러도 가장 가까운 data-action 버튼을 찾아 준다
    const button = e.target.closest('button[data-action]');
    if (!button) return;

    const id = Number(button.dataset.id);
    const { action } = button.dataset;
    if (action === 'borrow') show(library.borrow(id, $('borrower').value));
    if (action === 'return') show(library.giveBack(id));
});

$('reset').addEventListener('click', () => show(library.reset()));

render();