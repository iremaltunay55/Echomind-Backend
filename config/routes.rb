Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      namespace :admin do
        resources :packages
        resources :lessons, only: [] do
          resources :sentences, controller: "admin/sentences"
        end
      end
      namespace :auth do
        post :register, to: "registrations#create"
        post :login, to: "sessions#create"
        delete :logout, to: "sessions#destroy"
      end

      resource :profile, only: %i[show update]

      resources :packages, only: %i[index show] do
        resources :features, only: %i[index], controller: "package_features"
      end

      resources :subscriptions, only: %i[index show create update]

      resources :courses, only: %i[index show] do
        resources :lessons, only: %i[index show], controller: "courses/lessons"
      end

      resources :lessons, only: [] do
        resource :progress, only: %i[show update], controller: "lesson_progresses"
        resources :exercises, only: %i[index show], controller: "lessons/exercises"
        resources :sentences, only: %i[index show], controller: "lessons/sentences"
      end

      resources :lesson_progresses, only: %i[index update]
      resources :exercise_submissions, only: %i[index show create]
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
