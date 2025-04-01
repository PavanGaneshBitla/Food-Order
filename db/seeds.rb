# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Admin adds restaurants manually
admin = User.find_by(role: "admin")

Restaurant.create!([
  { name: "Spice Hub", location: "Hyderabad", phone_number: "9000011111", bus_halt: "Miyapur Bus Stop", user: admin },
  { name: "Taste Corner", location: "Bangalore", phone_number: "9000022222", bus_halt: "Majestic Bus Stand", user: admin },
  { name: "Food Express", location: "Chennai", phone_number: "9000033333", bus_halt: "Koyambedu Bus Terminal", user: admin }
])
