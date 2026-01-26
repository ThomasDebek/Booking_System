Rails.application.routes.draw do
  root to: "rooms#index"
  resources :rooms
  resources :bookings
  devise_for :users
end
