class CreateBusOperators < ActiveRecord::Migration[8.0]
  def change
    create_table :bus_operators do |t|
      t.string :name

      t.timestamps
    end
  end
end
