class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to books_user_path(@user)
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Lista de livros do usuário
  def books
    @user = User.find(params[:id])
    # Se estiver usando has_many :through
    @books = @user.books
  end

  # Remove livro do usuário
  def remove_book
    @user = User.find(params[:id])
    book_id = params[:book_id]

    # Busca na associação has_many :through
    user_book = @user.user_books.joins(:book).find_by(books: { open_library_id: book_id })
    user_book.destroy if user_book

    render json: { success: true }
  end

  # Adiciona livro ao usuário
  def add_book
  @user = User.find(params[:id])
  book_params = params.permit(:book_id, :title, :author, :year)

  # Encontra ou cria o livro (único no sistema)
  book = Book.find_or_create_by(open_library_id: book_params[:book_id]) do |b|
    b.title = book_params[:title]
    b.author = book_params[:author]
    b.year = book_params[:year]
  end

  # Associa via join table se ainda não estiver associado
  @user.books << book unless @user.books.exists?(book.id)

  render json: { success: true, book: book }
end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end