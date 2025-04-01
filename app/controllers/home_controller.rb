class HomeController < ApplicationController
  def index
    if user_signed_in?
      if current_user.admin?
        redirect_to admin_dashboard_path and return  # ✅ Ensure redirect exits method
      elsif current_user.restaurant_owner?
        redirect_to restaurant_owners_orders_path and return
      end
    end
    render :index
  end
end
