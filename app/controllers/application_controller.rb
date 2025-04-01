class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :authenticate_user! # Ensure user is signed in (change this based on roles)

  helper_method :current_restaurant_owner, :restaurant_owner_signed_in?

  def current_restaurant_owner
    @current_restaurant_owner ||= RestaurantOwner.find_by(user_id: current_user.id)
  end

  def restaurant_owner_signed_in?
    current_restaurant_owner.present?
  end
  protected
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone])
  end
 
  def after_sign_in_path_for(resource)
    case resource.class.name
    when "Admin"
      admin_dashboard_path  # Redirect admins
    when "RestaurantOwner"
      redirect_to restaurant_owner_orders_path
    else
      root_path  # Default redirection
    end
  end

  def current_restaurant
    @current_restaurant ||= Restaurant.find_by(user_id: current_user.id)
  end
  helper_method :current_restaurant # Makes it available in views
  

end
