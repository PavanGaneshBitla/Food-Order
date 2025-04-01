class MenuItem < ApplicationRecord
  belongs_to :restaurant

  validates :name, :price, presence: true
  validates :price, numericality: { greater_than: 0 }
  has_one_attached :image # Active Storage for image upload

end
