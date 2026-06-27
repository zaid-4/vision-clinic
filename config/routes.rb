Rails.application.routes.draw do
  root "home#index"

  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users

  resources :blog_posts, only: [ :index, :show ]
  get "blog/search", to: "blog_search#index", as: :blog_search

  namespace :admin do
    resource :dashboard, only: [ :show ]
    resources :users
    resources :doctor_profiles
    resources :patient_profiles
    resources :appointments
    resources :patient_records
    resources :prescriptions
    resources :medicines
    resources :invoices
    resources :payments
    resources :blog_posts
    resources :blog_categories
    resources :blog_tags
    resources :pages
    resources :page_sections
    resources :site_settings
  end

  namespace :doctor do
    resource :dashboard, only: [ :show ]
    resources :appointments
    resources :patients, only: [ :index, :show ]
    resources :patient_records
    resources :prescriptions
    resources :blog_posts
  end

  namespace :patient do
    resource :dashboard, only: [ :show ]
    resources :appointments
    resources :patient_records, only: [ :index, :show ]
    resources :prescriptions, only: [ :index, :show ]
    resources :invoices, only: [ :index, :show ]
    resources :payments, only: [ :index, :show ]
  end

  namespace :reception do
    resource :dashboard, only: [ :show ]
    resources :patients
    resources :appointments
    resources :invoices
    resources :payments
  end

  namespace :pharmacy do
    resource :dashboard, only: [ :show ]
    resources :medicines
    resources :orders, controller: "pharmacy_orders"
    resources :prescriptions, only: [ :index, :show ]
  end
end
