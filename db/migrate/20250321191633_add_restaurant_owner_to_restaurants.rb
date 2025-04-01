class AddRestaurantOwnerToRestaurants < ActiveRecord::Migration[8.0]
  def change
    add_column :restaurants, :restaurant_owner_id, :integer
  end
end
