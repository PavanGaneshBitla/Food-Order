class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

         has_many :restaurants, foreign_key: :user_id, dependent: :destroy
         has_many :orders, dependent: :destroy  # Ensures a user has many orders

         has_many :tickets

         has_many :orders, through: :tickets

        
          def admin?
            role == "admin"
          end
        
          def restaurant_owner?
            role == "restaurant_owner"
          end
        
          def normal_user?
            role == "user"
          end
        
        

end
