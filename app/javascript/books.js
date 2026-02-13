document.addEventListener("DOMContentLoaded", () => {
  const searchBtn = document.getElementById("search-btn");
  const searchInput = document.getElementById("search-input");
  const searchResults = document.getElementById("search-results");
  const userBooksUl = document.getElementById("user-books");

  // Variáveis iniciais passadas pelo Rails via ERB no layout ou na view
  const currentUserId = window.currentUserId;
  const userBookIds = window.userBookIds || [];
  const savedBooks = window.savedBooks || [];

  // Função para adicionar livro à lista do usuário
  function addBookToList(book) {
    const li = document.createElement("li");
    li.dataset.id = book.book_id;
    li.innerHTML = `
      ${book.title} — ${book.author || "Autor desconhecido"}
      <button class="remove-book-btn" data-id="${book.book_id}">Remover</button>
    `;
    userBooksUl.appendChild(li);

    // Evento para remover livro
    li.querySelector(".remove-book-btn").addEventListener("click", async (e) => {
      const bookId = e.target.dataset.id;

      const res = await fetch(`/users/${currentUserId}/remove_book`, {
        method: "DELETE",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
        },
        body: JSON.stringify({ book_id: bookId })
      });

      const data = await res.json();
      if (data.success) {
        li.remove();
        const index = userBookIds.indexOf(bookId);
        if (index > -1) userBookIds.splice(index, 1);

        const searchBtnInResults = document.querySelector(`#search-results button[data-id='${bookId}']`);
        if (searchBtnInResults) searchBtnInResults.disabled = false;
      }
    });
  }

  // Adiciona livros já salvos ao carregar a página
  savedBooks.forEach(book => addBookToList(book));

  // Evento de busca
  searchBtn.addEventListener("click", async () => {
    const query = searchInput.value.trim();
    if (!query) return;

    const res = await fetch(`/books/search?q=${encodeURIComponent(query)}`);
    const books = await res.json();

    searchResults.innerHTML = "";

    books.forEach(book => {
      const div = document.createElement("div");
      div.innerHTML = `
      <strong>${book.title}</strong> - ${book.author || "Autor desconhecido"}
      <button ${userBookIds.includes(book.open_library_id) ? "disabled=true" : ""} data-id="${book.open_library_id}">Selecionar</button>
    `;
      searchResults.appendChild(div);

      const btn = div.querySelector("button");
      btn.addEventListener("click", async () => {
        await fetch(`/users/${currentUserId}/add_book`, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
          },
          body: JSON.stringify({
            book_id: book.open_library_id,
            title: book.title,
            author: book.author || "Autor desconhecido",
            year: book.year || null
          })
        });

        btn.disabled = true;
        userBookIds.push(book.open_library_id);
        addBookToList({
          book_id: book.open_library_id,
          title: book.title,
          author: book.author || "Autor desconhecido"
        });
      });
    });
  });
});