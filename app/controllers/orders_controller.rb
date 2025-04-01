class OrdersController < ApplicationController
  before_action :authenticate_user!

  def index
    # If normal user, show only their orders
    @orders = current_user.orders.order(created_at: :desc)
  end

  def show
    @order = Order.find(params[:id])
    # Or if admin, you can skip the user scope, etc.
  end
  def reject
    @order = Order.find(params[:id])
    @order.update(status: 'rejected')
  
    flash[:notice] = "Order has been rejected."
    redirect_to restaurant_owners_orders_path
  end
  
end
