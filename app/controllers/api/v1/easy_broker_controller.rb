class Api::V1::EasyBrokerController < ApplicationController
  def collaborations
    api_service = EasyBrokerApi.new
    collaborations = api_service.get_list_collaborations(params)

    render json: collaborations
  end

  def add_contact
    api_service = EasyBrokerApi.new
    new_contact = api_service.create_contact(contact_params)

    render json: new_contact
  end

  private

  def contact_params
    params.require(:name)
    params.require(:phone)
    params.require(:email)
    params.require(:property_id)
    params.require(:source)
    params.require(:source)

    params.permit(
      :name,
      :phone,
      :email,
      :property_id,
      :message,
      :source,
    )
  end
end
