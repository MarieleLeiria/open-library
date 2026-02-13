class BooksController < ApplicationController


  def search
    query = params[:q]
    books = OpenLibraryService.search(query)  # retorna array de hashes
    render json: books
  end
end