Rails.application.routes.draw do
  resources :users
  resources :posts

  post "/posts/commit", to: "posts#create", as: :posts_commit

  get "up" => "rails/health#show", as: :rails_health_check
end