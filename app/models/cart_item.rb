class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  before_create :set_default_quantity

  def set_default_quantity
    self.quantity ||= 1
  end

  def total_price
    product.price * quantity
  end
end
