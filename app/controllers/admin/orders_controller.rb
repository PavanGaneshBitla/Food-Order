module Admin
  class OrdersController < ApplicationController
    before_action :authenticate_user!
    before_action :check_admin

    def index
      # Show all orders in the system
      @orders = Order.all.order(created_at: :desc)
    end

    private

    def check_admin
      redirect_to root_path, alert: "Access denied!" unless current_user.admin?
    end
  end
end
