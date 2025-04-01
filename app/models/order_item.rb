class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :menu_item
  belongs_to :menu_item, class_name: "MenuItem", foreign_key: "menu_item_id", optional: true

end
