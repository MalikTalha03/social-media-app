Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [ :show, :index, :edit, :update ]
  resources :follow_requests, only: [ :create, :update, :destroy ]
  resources :posts, only: [ :new, :create, :show, :index, :destroy ] do
    member do
      post "like", to: "likes#create"
      delete "like", to: "likes#destroy"
    end
  end
  resources :comments, only: [ :create, :destroy ]
  get "feed", to: "posts#index"
  root to: "posts#index"
end
