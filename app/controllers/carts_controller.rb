class CartsController < ApplicationController
    before_action :initialize_cart
  
    def show
      @cart_items = MenuItem.where(id: @cart.keys)
      @total_price = @cart_items.sum { |item| item.price * @cart[item.id.to_s] }
    end
  
    def add_item
      item_id = params[:item_id].to_s
      quantity = (params[:quantity].presence || 1).to_i
      @cart[item_id] ||= 0
      @cart[item_id] += quantity
      redirect_to cart_path, notice: "Item added to cart."
    end
  
    def update_item
      item_id = params[:item_id].to_s
      new_quantity = params[:quantity].to_i
      if new_quantity > 0
        @cart[item_id] = new_quantity
        message = "Cart updated."
      else
        @cart.delete(item_id)
        message = "Item removed from cart."
      end
      redirect_to cart_path, notice: message
    end
  
    def remove_item
      item_id = params[:item_id].to_s
      @cart.delete(item_id)
      redirect_to cart_path, notice: "Item removed from cart."
    end
  
    private
  
    def initialize_cart
      session[:cart] ||= {}
      @cart = session[:cart]
    end
  end
  