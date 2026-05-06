Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :onboardings, only: [:new, :create] do
    resources :steps, only: [:show, :update], controller: "onboarding_steps"
    member { get :summary; post :confirm }
  end

  root to: "onboardings#new"
end
