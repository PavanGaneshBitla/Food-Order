class RestaurantsController < ApplicationController
  before_action :authenticate_user! # Only logged-in users can search

  def index
    @restaurants = Restaurant.where(status: "approved")
  
    if params[:search].present?
      search_query = params[:search].strip.downcase
      Rails.logger.debug "Searching for: #{search_query}" # Debugging line
  
      @restaurants = @restaurants.where("LOWER(name) LIKE ?", "%#{search_query}%")
  
      Rails.logger.debug "Found Restaurants: #{@restaurants.inspect}" # Debugging line
    end
  
    if params[:halt_location].present?
      halt_location = params[:halt_location].strip.downcase
      Rails.logger.debug "Searching for Halt Location: #{halt_location}"  # Debugging line
  
      # Use ILIKE for PostgreSQL or LOWER() for SQLite
      if ActiveRecord::Base.connection.adapter_name.downcase.include?("postgresql")
        @restaurants = @restaurants.where("location ILIKE ?", "%#{halt_location}%")
      else
        @restaurants = @restaurants.where("LOWER(location) LIKE ?", "%#{halt_location}%")
      end
  
      Rails.logger.debug "Filtered by Halt Location: #{@restaurants.inspect}"  # Debugging line
    end
  end
  
  


  def show
    @restaurant = Restaurant.find(params[:id])
    @available_menu_items = @restaurant.menu_items.where(availability: true)

  end
  
end
