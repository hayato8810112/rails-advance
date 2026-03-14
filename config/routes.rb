Rails.application.routes.draw do
  namespace :admin do
    resources :events, only: [:index] do
      resources :participants, only: [:index, :show]
    end
  end

  mount RailsAdmin::Engine => '/admin', as: 'rails_admin'
  devise_for :users

  resources :events do
    resources :participants, only: [:create]
  end

  get "participants/confirm"

  # health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  root "events#index"
end