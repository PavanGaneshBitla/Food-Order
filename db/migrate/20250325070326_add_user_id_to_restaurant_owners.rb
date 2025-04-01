class AddUserIdToRestaurantOwners < ActiveRecord::Migration[8.0]
  def change
    add_column :restaurant_owners, :user_id, :integer
  end
end
