Rails.application.routes.draw do
  resource :session
  resource :registration, only: [ :new, :create ]
  resources :passwords, param: :token
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  resources :exercises, only: [ :index, :new, :create, :edit, :update, :destroy ]

  get "daily/:date", to: "daily_workouts#show", as: :daily_workout, constraints: { date: /\d{4}-\d{2}-\d{2}/ }
  
  resources :workout_sets do
    collection do
      patch :bulk_update
    end
  end

  resources :workout_logs do
    patch :weight_level_update, on: :member
  end


  resources :workout_logs, only: [ :create, :show, :destroy ] do
    member do
      patch :move_up
      patch :move_down
    end
    resources :workout_sets, only: [ :create, :update, :destroy ], shallow: true
  end

  get "calendar", to: "calendar#index"
  root "calendar#index"
end
