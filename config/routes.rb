Rails.application.routes.draw do
  # Página inicial
  root "home#index"

  # Usuários (cadastro e lista)
  resources :users, only: [:new, :create, :index] do
    member do
      get  :books       # página de busca e lista de livros do usuário
      post :add_book    # adicionar livro via AJAX
      delete :remove_book # remover livro via AJAX
    end
  end

  # Alias para signup (apenas GET e POST)
  get  "/signup", to: "users#new",    as: "signup"
  post "/signup", to: "users#create"

  # Login/Sessão
  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Busca de livros via API
  get "/books/search", to: "books#search"
end