Rails.application.routes.draw do
  devise_for :users
  root "albums#index"

  resources :albums do
    member do
      delete "remove_tag/:tag_id", to: "albums#remove_tag", as: :remove_tag
    end
  end

  patch "/attach_profile_image", to: "albums#attach_profile_image"


  get "/about_us", to: "albums#about_us", as: :about
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
