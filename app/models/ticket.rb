class Ticket < ApplicationRecord
    belongs_to :user
    belongs_to :bus_operator
    has_many :orders
    before_save :assign_user_if_exists

    validates :seat_number, :price, :status, :pnr, presence: true
    validates :email, presence: true
    before_validation :generate_pnr, on: :create  # Generate PNR before validation
    validates :pnr, presence: true, uniqueness: true


   
  private

  def generate_pnr
    self.pnr ||= "PNR#{SecureRandom.hex(3).upcase}"  # Example: PNR5F2A1B
  end

  private

  def assign_user_if_exists
    user = User.find_by(email: self.email) # Find user by email
    self.user_id = user.id if user.present?
  end

  end
  