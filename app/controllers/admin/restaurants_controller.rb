class Admin::RestaurantsController < ApplicationController
    before_action :set_restaurant, only: [:show, :edit, :update, :destroy]
  
    def index
      @restaurants = Restaurant.all
    end
  
    def show
    end
  
    def new
      @restaurant = Restaurant.new
    end
  

    def approve
        @restaurant = Restaurant.find(params[:id])
        @restaurant.update(status: "approved")
        redirect_to admin_restaurants_path, notice: "Restaurant approved successfully!"
      end

      def reject
        @restaurant = Restaurant.find(params[:id])
        @restaurant.update(status: "rejected")
        redirect_to admin_restaurants_path, alert: "Restaurant rejected!"
      end


    def create
        @restaurant = current_user.restaurants.build(restaurant_params)
      
        if @restaurant.save
          redirect_to admin_restaurants_path, notice: "Restaurant successfully created!"
        else
          render :new, status: :unprocessable_entity
        end
      end
  
    def edit
    end
  
    def update
        if @restaurant.update(restaurant_params)
          redirect_to admin_restaurants_path, notice: "Restaurant updated successfully!"
        else
          flash.now[:alert] = "Failed to update restaurant."
          render :edit
        end
      end
  
      def destroy
        @restaurant = Restaurant.find(params[:id])
        @restaurant.destroy
      
        redirect_to admin_restaurants_path, notice: "Restaurant deleted successfully!"
      end
      
    private
  
    def set_restaurant
      @restaurant = Restaurant.find(params[:id])
    end
  
    private

    def restaurant_params
      params.require(:restaurant).permit(:name, :location, :phone_number, :bus_halt, :image)
    end
    
    
  end
  