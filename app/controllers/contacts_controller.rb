class ContactsController < ApplicationController
  def index
    @contacts = Contact.all
  end

  def new
    @contact = Contact.new
    @contact.phones.build
  end

  def create
    @contact = Contact.new(contact_params)
    if @contact.save
      redirect_to contacts_path
    else
      render :new
    end
  end

  private

  def contact_params
    params.require(:contact).permit(
      :name,
      :dob,
      :email,
      phones_attributes: [:id, :phone_type, :number, :_destroy]
    )
  end
end