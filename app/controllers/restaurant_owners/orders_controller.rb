module RestaurantOwners
  class OrdersController < ApplicationController
    before_action :authenticate_user!
    before_action :check_restaurant_owner
    before_action :set_order, only: [:update_status, :accept, :reject]

    def index
      @orders = Order.joins(:restaurant)
                     .where(restaurants: { restaurant_owner_id: 5 })
                     .order(created_at: :desc)
    end

    # def update_status
    #   new_status = params[:status]

    #   if %w[Accepted Rejected].include?(new_status)
    #     if @order.update(status: new_status)
    #       flash[:notice] = "Order #{new_status.downcase} successfully."
    #     else
    #       flash[:alert] = "Failed to update order status."
    #     end
    #   else
    #     flash[:alert] = "Invalid status update."
    #   end

    #   redirect_to restaurant_owners_orders_path
    # end
    def update_status
      @order = Order.find_by(id: params[:id])
    
      if @order.nil?
        flash[:alert] = "Order not found."
        redirect_to restaurant_owners_orders_path and return
      end
    
      new_status = params[:status]
      puts "New status: #{new_status}"  # Debugging line

      if %w[Accepted Rejected].include?(new_status)
        if @order.update(status: new_status)
          flash[:notice] = "Order #{new_status} successfully."
        else
          flash[:alert] = "Failed to update order status."
        end
      else
        flash[:alert] = "Invalid status update."
      end
    
      redirect_to restaurant_owners_orders_path
    end
    
    # def accept
    #   if @order.update(status: "Accepted")
    #     flash[:notice] = "Order accepted successfully."
    #   else
    #     flash[:alert] = "Failed to accept the order."
    #   end
    #   redirect_to restaurant_owners_orders_path
    # end

    # def reject
    #   @order = Order.find(params[:id])
    #   @order.update(status: "rejected")
  
    #   redirect_to restaurant_owners_orders_path, notice: "Order has been rejected."
    #   if @order.update(status: "Rejected")
    #     flash[:notice] = "Order rejected successfully."
    #   else
    #     flash[:alert] = "Failed to reject the order."
    #   end
    # end
    def accept
      if @order.update(status: "Accepted")
        flash[:notice] = "Order accepted successfully."
      else
        flash[:alert] = "Failed to accept the order."
      end
      redirect_to restaurant_owners_orders_path
    end
    
    def reject
      if @order.update(status: "Rejected")
        flash[:notice] = "Order rejected successfully."
      else
        flash[:alert] = "Failed to reject the order."
      end
      redirect_to restaurant_owners_orders_path
    end
    def mark_delivered
      @order = Order.find(params[:id])
      if @order.update(status: "Delivered")
        flash[:notice] = "Order marked as Delivered successfully!"
      else
        flash[:alert] = "Failed to update order status."
      end
      redirect_to restaurant_owners_orders_path  # Redirects to the orders list page
    end
    
    private

    def check_restaurant_owner
      unless current_user.restaurant_owner?
        redirect_to restaurant_owners_dashboard_path, alert: "Access denied!"
      end
    end

    

    def set_order
      @order = Order.find_by(id: params[:id])

      if @order.nil?
        redirect_to restaurant_owners_orders_path, alert: "Order not found." and return
      end

      unless @order.restaurant&.restaurant_owner_id == current_user.id
        redirect_to restaurant_owners_orders_path, alert: "Unauthorized action." and return
      end
    end
  end
end
