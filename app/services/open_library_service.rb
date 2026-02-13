class OpenLibraryService
  include HTTParty
  base_uri "https://openlibrary.org"

  # Busca livros por query
  def self.search(query)
    response = get("/search.json", query: { q: query, limit: 10 })
    return [] unless response.success?

    response["docs"].map do |book|
      {
        open_library_id: book["key"],   # ex: "/works/OL123W"
        title: book["title"],
        author: book["author_name"]&.first,
        year: book["first_publish_year"]
      }
    end
  end

  # Busca detalhes de um livro pelo ID (novo)
  def self.find(book_id)
    # garante que book_id seja só o path, ex: "/works/OL123W"
    path = book_id.start_with?("/") ? book_id : "/#{book_id}"
    response = get("#{path}.json")
    return nil unless response.success?

    {
      open_library_id: response["key"],
      title: response["title"],
      author: response["authors"]&.map { |a| a["name"] }&.join(", "),
      year: response["first_publish_date"]
    }
  end
end