Rails.application.routes.draw do
  
  scope :auth do
    post "login", to: "authentication#login"
    post "register", to: "users#create"
  end 

  resources :users
  resources :categories
  resources :products
  
  resources :sales do
    collection do
      get 'daily_report'
    end
  end
  
  resources :cash_registers do
  collection do
    post 'open'
    post 'close'
    get 'status'
  end
end
  get "up" => "rails/health#show", as: :rails_health_check
end