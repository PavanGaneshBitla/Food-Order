class Order < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant
  has_many :order_items, dependent: :destroy
  # validates :role, presence: true
  belongs_to :ticket

  before_create :set_default_status  # Ensure this callback exists

  VALID_STATUSES = ["Accepted","Rejected","pending", "confirmed", "delivered", "canceled", "paid"].freeze

  validates :status, inclusion: { in: ["Accepted","Rejected","pending", "confirmed", "delivered", "canceled", "paid"] }
  # Default status when a new order is created
  after_initialize :set_default_status, if: :new_record?
  
    # Validation for status
  validates :status, inclusion: { in: VALID_STATUSES }

  # Scopes for order filtering
  scope :today, -> { where("created_at >= ?", Time.zone.now.beginning_of_day) }
  scope :pending, -> { where(status: "pending") }
  scope :completed, -> { where(status: "completed") }
  

  # Define status methods manually
  def pending?
    self.status == "pending"
  end

  def completed?
    self.status == "completed"
  end

  def accepted?
    self.status == "Accepted"
  end

  def rejected?
    self.status == "Rejected"
  end
  before_save :calculate_total_price  # Ensure the total is calculated before saving

  def calculate_total_price
    self.total_price = order_items.sum { |item| item.menu_item.price * item.quantity }
  end
  private

  def set_default_status
    self.status ||= "pending"
  end
end
