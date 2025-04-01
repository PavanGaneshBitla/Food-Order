class AddFoodItemToOrderItems < ActiveRecord::Migration[8.0]
  def change
    add_column :order_items, :food_item_id, :integer
  end
end
