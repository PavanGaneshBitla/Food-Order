Rails.application.routes.draw do
  devise_for :restaurant_owners
  root 'home#index'  # Set Home Page

  # Devise Authentication
  devise_for :users
  get 'restaurant_owner/dashboard', to: 'restaurant_owners/dashboard#dashboard', as: :restaurant_owner_dashboard


  # Tickets

  # Orders for normal users
  resources :orders, only: [:index, :show]

  # Payments
  resources :payments, only: [:new, :create]
     
  
  resources :tickets, only: [:index] 

  get '/my_tickets', to: 'tickets#user_tickets', as: 'user_tickets'


  # Restaurants Routes
  resources :restaurants, only: [:index, :show] do
    collection do
      post 'search', to: 'restaurants#search'
    end
  end

  # Admin Namespace
  namespace :admin do
    get "user_tickets/index"
    get 'dashboard', to: 'dashboard#index'

   
    resources :orders, only: [:index]

    resources :restaurants do
      member do
        patch 'approve'
        patch 'reject'
      end
      resources :menu_items, only: [:index, :new, :create, :edit, :update, :destroy]  # Nested menu_items
    end
  end

  # Restaurant Owners Namespace (Fixed)
  namespace :restaurant_owners do
    authenticate :user, ->(user) { user.restaurant_owner? } do
      get 'restaurant_owner/dashboard', to: 'restaurant_owners#dashboard', as: :restaurant_owner_dashboard    
    resources :orders, only: [:index, :show, :update, :destroy] do
      patch 'orders/:id/mark_delivered', to: 'restaurant_owners/orders#mark_delivered', as: 'mark_delivered'
      member do
        patch :accept
        patch :reject
        patch :update_status
      end
    end
  end
end

  # A singular resource for the cart:
  resource :cart, only: [:show] do
    post :add_item
    patch :update_item
    delete :remove_item
  end

  resources :orders do
    member do
      patch :reject
    end
  end

  namespace :admin do
    resources :tickets
  end
  


  
  # Health Check Route
  get "up" => "rails/health#show", as: :rails_health_check
end

