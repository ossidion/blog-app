# Routes tells Rails what URLs to respond to. The resources :posts line automatically creates RESTful routes like:

  # GET /posts
  # GET /posts/new
  # POST /posts
  # GET /posts/:id
  # etc.

# *** This is one of the magical parts about Rails.  Rails automatically generates all seven RESTful routes for the posts resource, mapping them to controller actions, so the app can respond to HTTP requests. The line which does this is: 'resources :posts'.  

# Recap, REST stands for Respresentational State Transfer. A RESTful API is one that follows specific conventions to make client-server communication predictable, structured and stateless. This basically means you map HTTP methods (verbs such as GET and POST) to CRUD operations on resources such as post, users, etc. 

Rails.application.routes.draw do
  resources :posts
  root "posts#index"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
