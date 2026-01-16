class Cart < ApplicationRecord
  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items

  def total_quantity
    cart_items.sum(:quantity)
  end
end

def total_price
  cart_items.joins(:product).sum("cart_items.quantity * products.price")
end

