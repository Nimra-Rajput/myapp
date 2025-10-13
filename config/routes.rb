Rails.application.routes.draw do
 
  get    "/signin",  to: "sessions#signin"
  post   "/signin",  to: "sessions#create"
  delete "/signout", to: "sessions#destroy"
  get  "/signup",  to: "sessions#signup"
  post "/signup",  to: "sessions#register"


  
  resources :products, except: [:show]   
  resource  :cart, only: [:show, :destroy]
  resources :line_items, only: [:create, :update, :destroy]

  resource  :checkout, only: :create           
  get  "/success", to: "checkouts#success"     
  get  "/cancel",  to: "checkouts#cancel"      

  
  root "home#index"
end
