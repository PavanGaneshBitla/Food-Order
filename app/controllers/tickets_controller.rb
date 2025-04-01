class TicketsController < ApplicationController
  def index
  end

  def new
  end

  def create
  end

  def show
  end

  def edit
  end

  def update
  end

  def destroy
  end

  before_action :authenticate_user!  # Ensure user is logged in

  def user_tickets
    @tickets = Ticket.where(email: current_user.email)  # Show only tickets booked by logged-in user
  end
end
