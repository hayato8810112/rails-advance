Rails.application.routes.draw do
  devise_for :users

  resources :events do
    resources :participants, only: [:create]
  end

  # Reveal health status on /up
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA routes
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "participants/confirm"
  # Root
  root "events#index"
end
