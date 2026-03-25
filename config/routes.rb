Rails.application.routes.draw do
  root 'players#index'
  resources :players, only: [:index, :show]
  resources :teams, only: [:index, :show]
  resources :positions, only: [:index, :show]
  get '/about', to: 'about#index'
end