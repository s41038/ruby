Rails.application.routes.draw do
  resources :products
  resources :categories

  resources :carts, only: [:show] do
    # teraz helper nazywa się add_item_cart_path itp.
    post "add/:product_id", to: "carts#add_item", as: "add_item"
    delete "remove/:item_id", to: "carts#remove_item", as: "remove_item"
    patch "increase/:item_id", to: "carts#increase", as: "increase_item"
    patch "decrease/:item_id", to: "carts#decrease", as: "decrease_item"
  end

  root "products#index"
end
