class CreateRestaurants < ActiveRecord::Migration[8.0]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.string :location
      t.string :phone_number
      t.string :bus_halt
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
