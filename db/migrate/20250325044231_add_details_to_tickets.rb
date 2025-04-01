class AddDetailsToTickets < ActiveRecord::Migration[8.0]
  def change
    add_column :tickets, :gender, :string
    add_column :tickets, :destination_point, :string
    add_column :tickets, :dropping_point, :string
  end
end
