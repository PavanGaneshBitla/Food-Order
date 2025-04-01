class PaymentsController < ApplicationController
  before_action :authenticate_user!

  def new
    # Show a form to collect dummy credit card details
    @total_amount = calculate_cart_total
  end

  def create
    # 1. Gather credit card details and set up the dummy gateway
    cc_params = params[:credit_card]
    gateway = ActiveMerchant::Billing::BogusGateway.new

    credit_card = ActiveMerchant::Billing::CreditCard.new(
      number: cc_params[:number],
      month: cc_params[:month],
      year: cc_params[:year],
      verification_value: cc_params[:cvv],
      first_name: cc_params[:first_name],
      last_name: cc_params[:last_name]
    )

    unless credit_card.valid?
      flash[:error] = "Invalid credit card details."
      return redirect_to new_payment_path
    end

    amount_in_cents = (calculate_cart_total * 100).to_i
    response = gateway.purchase(amount_in_cents, credit_card)

    if response.success?
      # 2. Determine the restaurant for the order.
      # Assume all items are from the same restaurant.
      cart_item_ids = session[:cart].keys
      menu_items = MenuItem.where(id: cart_item_ids)
      restaurant = menu_items.first&.restaurant

      unless restaurant
        flash[:error] = "Unable to determine the restaurant for your order."
        return redirect_to cart_path
      end

      # 3. Create the order with restaurant association
      # order = current_user.orders.create!(
      #   total: calculate_cart_total,
      #   status: "paid",
      #   restaurant: restaurant
      # )

      order = Order.new(restaurant_id: restaurant.id, status: "confirmed", user_id: current_user.id, total: calculate_cart_total, ticket_id: 9)
      
      if order.save 
        # 4. Create order items for each cart entry
        session[:cart].each do |menu_item_id, quantity|
          menu_item = MenuItem.find(menu_item_id)
          order.order_items.create!(
            menu_item_id: menu_item.id,
            quantity: quantity,
            price: menu_item.price
            )
          end
      else
        Rails.logger.info "=============="
        Rails.logger.info "order not saved" 
        Rails.logger.info order.errors  
        Rails.logger.info "=============="
      end
        
      # 5. Clear the cart and redirect with a success message
      session[:cart] = {}
      flash[:notice] = "Payment successful! Your order will be delivered in 40 minutes."
      redirect_to order_path(order)
    else
      flash[:error] = "Payment failed: #{response.message}"
      redirect_to new_payment_path
    end
  end

  private

  def calculate_cart_total
    cart = session[:cart] || {}
    items = MenuItem.where(id: cart.keys)
    items.sum { |item| item.price * cart[item.id.to_s].to_i }
  end
end
