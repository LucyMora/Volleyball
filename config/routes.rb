Rails.application.routes.draw do
  resources :teams
  resources :matches
  root "matches#index"
end
