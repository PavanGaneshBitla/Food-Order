class Admin::MenuItemsController < ApplicationController
    before_action :authenticate_user!
    before_action :check_admin
    before_action :set_restaurant
    before_action :set_menu_item, only: [:edit, :update, :destroy]
  
    def index
      @menu_items = @restaurant.menu_items
    end
    def edit
        @menu_item = @restaurant.menu_items.find(params[:id])
      end
      
    def create
      @menu_item = @restaurant.menu_items.new(menu_item_params)
      if @menu_item.save
        redirect_to admin_restaurant_menu_items_path(@restaurant), notice: "Menu item added successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end
  
    def new
        @restaurant = Restaurant.find(params[:restaurant_id])
        @menu_item = @restaurant.menu_items.build  # ✅ Ensure @menu_item is initialized
      end
      
      
  
    def update
        if @menu_item.update(menu_item_params)
          redirect_to admin_restaurant_menu_items_path(@restaurant), notice: "Menu Item updated successfully."
        else
          render :edit, status: :unprocessable_entity
        end
      end
      
      
  
    def destroy
      @menu_item.destroy
      redirect_to admin_restaurant_menu_items_path(@restaurant), notice: "Menu item removed successfully."
    end
  
    private
  
    def set_restaurant
      @restaurant = Restaurant.find_by(id: params[:restaurant_id])
      redirect_to admin_restaurants_path, alert: "Restaurant not found." unless @restaurant
    end
  
    def set_menu_item
      @menu_item = @restaurant.menu_items.find_by(id: params[:id])
      redirect_to admin_restaurant_menu_items_path(@restaurant), alert: "Menu item not found." unless @menu_item
    end
  
    def menu_item_params
      params.require(:menu_item).permit(:name, :price, :image, :availability)
    end
  
    def check_admin
      redirect_to root_path, alert: "Access denied!" unless current_user.admin?
    end

    def menu_item_params
        params.require(:menu_item).permit(:name, :price, :availability, :image)
      end

  end
  