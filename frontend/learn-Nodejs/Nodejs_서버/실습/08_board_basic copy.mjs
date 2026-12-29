app.get('/', (req, res) => {
  res.send(`
    <h1>글 등록</h1>
    <form action="/posts" method="post">
      <p><input name="title" placeholder="제목"></p>
      <p><input name="name" placeholder="이름"></p>
      <p><textarea name="text" placeholder="내용"></textarea></p>
      <button>등록</button>
    </form>

    <h1>전체 글 목록</h1>
    <ul id="list"></ul>

    <script>
      async function showPosts() {
        const res = await fetch('/posts');      // 서버에 목록 요청
        const posts = await res.json();         // JSON을 배열로 변환
        const list = document.querySelector('#list');

        for (const post of posts) {             // 글을 하나씩 꺼내서
          const li = document.createElement('li');
          li.textContent = post.id + '. ' + post.title + ' / ' + post.name + ' / ' + post.text;
          list.append(li);                      // 화면에 추가
        }
      }
      showPosts();
    </script>
  `);
});