class CreateTickets < ActiveRecord::Migration[8.0]
  def change
    create_table :tickets do |t|
      t.integer :user_id
      t.integer :bus_operator_id
      t.string :seat_number
      t.decimal :price
      t.string :status
      t.string :pnr

      t.timestamps
    end
  end
end
