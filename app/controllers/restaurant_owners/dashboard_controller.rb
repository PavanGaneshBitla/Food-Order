module RestaurantOwners
  class DashboardController < ApplicationController
    before_action :authenticate_restaurant_owner!, except: [:dashboard]
    before_action :authenticate_user!, except: [:dashboard]# Ensure user is logged in

    def dashboard
      @restaurant = Restaurant.where(restaurant_owner_id: 5)
      @orders = @restaurant.flat_map(&:orders)

      Rails.logger.info "============================"
      Rails.logger.info @orders
      Rails.logger.info "============================"

      Rails.logger.info "============================"
      Rails.logger.info @restaurant
      Rails.logger.info "============================"

      @total_orders = @orders.size
      @pending_orders = @orders.count { |order| order.status == "pending" }
      @completed_orders = @orders.count { |order| order.status == "completed" }

    end

    private

    def ensure_restaurant_owner
      unless current_user.restaurant_owner?
        redirect_to root_path, alert: "Access Denied!"
      end
    end

    def index
      @restaurants = current_user.restaurants

      if @restaurants.present?
        restaurant_ids = @restaurants.pluck(:id)

        @today_orders = Order.where(restaurant_id: restaurant_ids)
                             .where("created_at >= ?", Time.zone.now.beginning_of_day)

        @pending_orders = Order.where(restaurant_id: restaurant_ids, status: "pending").count
        @completed_orders = Order.where(restaurant_id: restaurant_ids, status: "completed").count
        @total_orders = Order.where(restaurant_id: restaurant_ids).count
      else
        @today_orders = []
        @pending_orders = 0
        @completed_orders = 0
        @total_orders = 0
      end
    end
  end
end
