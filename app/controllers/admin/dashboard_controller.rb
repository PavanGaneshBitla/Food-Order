class Admin::DashboardController < ApplicationController
  before_action :admin_only

  def index
    if current_restaurant.nil?
      redirect_to root_path, alert: "You are not associated with any restaurant."
    else
  @users_count = User.count
  @orders_count = Order.count
  @restaurants_count = Restaurant.count
  @restaurants = Restaurant.all
  @total_tickets = Ticket.count # Count all booked tickets
  @today_orders = current_restaurant.orders.where("created_at >= ?", Time.zone.today.beginning_of_day).count
  @pending_orders = current_restaurant.orders.where(status: "pending").count
  @completed_orders = current_restaurant.orders.where(status: "completed").count
  @total_orders_today = Order.today.count
      @pending_orders = Order.pending.count
      @completed_orders = Order.completed.count
end
end
  private

  def admin_only
    unless current_user&.role == "admin"
      redirect_to root_path, alert: "You are not authorized to access this page."
    end
  end

    def ensure_restaurant_owner
      unless current_restaurant
        redirect_to root_path, alert: "Access denied! You are not a restaurant owner."
      end
  end

end
