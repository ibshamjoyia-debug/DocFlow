Rails.application.routes.draw do
  namespace :admin do
    get "documents/index"
    get "documents/assign_reviewers"
    get "documents/update_reviewers"
  end
  devise_for :users

  get "up" => "rails/health#show", as: :rails_health_check

  root "home#index"
  get :dashboard, to: "home#dashboard"

  resources :documents do
    member do
      put :submit
      put :start_review
      put :revise
    end
  end

  resources :approvals, only: [:index] do
  member do
    put :update_status
    delete :destroy
  end
  end

  namespace :admin do
  resources :documents, only: [:index] do
    member do
      get :get_reviewers
      patch :update_reviewers
    end
  end
end
end
