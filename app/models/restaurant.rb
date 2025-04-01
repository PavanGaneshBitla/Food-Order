class Restaurant < ApplicationRecord
  belongs_to :restaurant_owner, class_name: "User", foreign_key: "restaurant_owner_id", optional: true

  belongs_to :user
  has_many :orders
  has_many :menu_items, dependent: :destroy


  has_one_attached :image

  validates :name, :location, :phone_number, :bus_halt, presence: true

  # Status management without using enums
  def approved?
    self.status == "approved"
  end

  def rejected?
    self.status == "rejected"
  end

  def pending?
    self.status == "pending"
  end
end

