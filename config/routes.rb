Rails.application.routes.draw do
  resources :products, only: [:index, :show, :create, :destroy]
  resources :orders, only: [:index, :create]
end