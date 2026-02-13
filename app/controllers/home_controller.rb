class HomeController < ApplicationController
  def index
    @user_books = []

    if current_user&.book_ids.present?
      @user_books = current_user.book_ids.compact.map do |book_id|
        OpenLibraryService.find(book_id) if book_id.present?
      end.compact
    end
  end
end