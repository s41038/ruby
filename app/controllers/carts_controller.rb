
class CartsController < ApplicationController
  before_action :set_cart

  def show
  end

  def add_item
    product = Product.find(params[:product_id])
    @cart_item = @cart.cart_items.find_or_initialize_by(product: product)
    @cart_item.quantity ||= 0
    @cart_item.quantity += 1
    @cart_item.save

    respond_with_cart
  end

  def remove_item
    item = @cart.cart_items.find(params[:item_id])
    item.destroy
    respond_with_cart
  end

  def increase
    item = @cart.cart_items.find(params[:item_id])
    item.update(quantity: item.quantity + 1)
    respond_with_cart
  end

  def decrease
    item = @cart.cart_items.find(params[:item_id])
    if item.quantity > 1
      item.update(quantity: item.quantity - 1)
    else
      item.destroy
    end
    respond_with_cart
  end

  private

  def set_cart
    @cart = Cart.first_or_create
  end

  def respond_with_cart
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to cart_path(@cart) }
    end
  end
end