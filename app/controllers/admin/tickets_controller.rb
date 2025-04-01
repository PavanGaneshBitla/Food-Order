module Admin
  class TicketsController < ApplicationController
    before_action :set_ticket, only: [:show, :edit, :update, :destroy]
    
    # Show all tickets
    def index
      @tickets = Ticket.all
    end


    def create
      @ticket = Ticket.new(ticket_params)
      
      if @ticket.save
        redirect_to admin_tickets_path, notice: 'Ticket was successfully created.'
      else
        puts @ticket.errors.full_messages # Debug: Print errors in console
        flash[:alert] = @ticket.errors.full_messages.join(", ") # Show errors in UI
        render :new, status: :unprocessable_entity
      end
    end
    
    def generate_pnr
      self.pnr = SecureRandom.hex(5).upcase if self.pnr.blank?
    end
    


    # Show a specific ticket
    def show
      @ticket = Ticket.find(params[:id])
    end

    # Edit ticket details
    def edit
      @ticket = Ticket.find(params[:id])
    end

    # Update ticket details
    def update
      @ticket = Ticket.find(params[:id])
      if @ticket.update(ticket_params)
        redirect_to admin_tickets_path, notice: 'Ticket was successfully updated.'
      else
        render :edit
      end
    end

    def new
      @ticket = Ticket.new  # Initialize a new Ticket object
    end
  

    # Destroy a ticket
    def destroy
      @ticket = Ticket.find(params[:id])
      @ticket.destroy
      redirect_to admin_tickets_path, notice: 'Ticket was successfully deleted.'
    end


    private

  def set_ticket
    @ticket = Ticket.find(params[:id])
  end

    private

    # Strong parameters to prevent mass-assignment vulnerabilities
    private

    def ticket_params
      params.require(:ticket).permit(:user_id, :bus_operator_id, :seat_number, :price, :status, :gender, :destination_point, :dropping_point, :email)
    end
    
    def authenticate_admin!
      redirect_to root_path unless current_user.admin?
    end

  end
end
