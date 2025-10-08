# Rails.application.routes.draw do
#   mount Rswag::Ui::Engine => '/api-docs'
#   mount Rswag::Api::Engine => '/api-docs'
#   # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

#   # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
#   # Can be used by load balancers and uptime monitors to verify that the app is live.
#   get "up" => "rails/health#show", as: :rails_health_check

#   # Defines the root path route ("/")
#   # root "posts#index"
# end
Rails.application.routes.draw do
  root "short_urls#new"

  namespace :api do
    namespace :v1 do
      resources :short_urls, only: [:create]
    end
  end

  resources :short_urls, only: [:new, :create]
  get '/:short_code', to: 'redirects#show', as: :short
end
