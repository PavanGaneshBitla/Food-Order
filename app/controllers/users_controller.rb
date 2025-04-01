class UsersController < ApplicationController
    before_action :authenticate_user! # Ensure only logged-in users can access this


    # User Dashboard Page
    def dashboard
    end
  
    # Handle Restaurant Search Based on Location
    def search_restaurants
      pnr = params[:pnr]
      location = params[:location]
  
      # Fetch restaurants near the entered location
      @restaurants = Restaurant.where(bus_halt: location)
  
      # Render search results
      render 'dashboard'
    end
  end
  