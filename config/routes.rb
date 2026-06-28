Rails.application.routes.draw do
  root "home#index"

  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users

  resources :blog_posts, only: [ :index, :show ], param: :slug
  get "blog/search",          to: "blog_search#index",  as: :blog_search
  get "blog/category/:slug",  to: "blog_posts#index",   as: :blog_category
  resources :pages,           only: [ :show ],           param: :slug
  resources :services,        only: [ :index, :show ],   param: :slug

  namespace :admin do
    resource :dashboard, only: [ :show ]
    resources :users
    resources :doctor_profiles
    resources :patient_profiles
    resources :appointments do
      member do
        patch :confirm
        patch :check_in
        patch :start
        patch :complete
        patch :cancel
        patch :no_show
      end
    end
    resources :patient_profiles do
      resources :patient_records
    end
    resources :prescriptions do
      member { get :print }
    end
    resources :medicines
    resources :invoices do
      member do
        patch :adjust
        get   :print
      end
    end
    resources :payments, only: [ :index, :show ]
    resources :blog_posts do
      member do
        patch :publish
        patch :unpublish
      end
    end
    resources :blog_categories
    resources :blog_tags
    resources :pages
    resources :services
    resource  :site_settings, only: [:show, :update]
    get "audit_log", to: "audit_log#index", as: :audit_log
  end

  namespace :doctor do
    resource :dashboard, only: [ :show ]
    resources :appointments, only: [ :index, :show ] do
      member do
        patch :start
        patch :complete
      end
    end
    resources :patients, only: [ :index, :show ]
    resources :patient_profiles, only: [] do
      resources :patient_records
    end
    resources :prescriptions
    resources :blog_posts
  end

  namespace :patient do
    resource :dashboard, only: [ :show ]
    resources :appointments, only: [ :index, :show, :new, :create ] do
      member do
        patch :cancel
      end
    end
    resources :patient_records, only: [ :index, :show ]
    resources :prescriptions, only: [ :index, :show ]
    resources :invoices, only: [ :index, :show ]
    resources :payments, only: [ :index, :show ]
  end

  namespace :reception do
    resource :dashboard, only: [ :show ]
    resources :patients
    resources :appointments do
      member do
        patch :confirm
        patch :check_in
        patch :cancel
        patch :no_show
      end
    end
    resources :invoices do
      member do
        patch :issue
      end
    end
    resources :payments, only: [ :new, :create ]
  end

  namespace :pharmacy do
    resource :dashboard, only: [ :show ]
    resources :medicines
    resources :prescriptions, only: [ :index, :show ] do
      member do
        patch :dispense
      end
    end
  end
end
