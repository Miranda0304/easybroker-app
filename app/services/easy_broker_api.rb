require "faraday"

class EasyBrokerApi
  def initialize(base_url: ENV["BASE_URL"], api_key: ENV["EASYBROKER_API_KEY"])
    @conn = Faraday.new(url: base_url) do |f|
      f.request :json
      f.response :json
      f.adapter :net_http
      f.options.timeout = 5
      f.options.open_timeout = 2

      f.headers["X-Authorization"] = api_key
      f.headers["Content-Type"] = "application/json"
      f.headers["Accept"] = "application/json"
    end
  end

  def handle_response(response)
    if response.success?
      response.body
    else
      raise StandardError, "EasyBroker API Error: #{response.status} - #{response.body}"
    end
  end

  def get_list_collaborations(params)
    page = params[:page] || 1
    limit = params[:limit] || 10
    response = @conn.get("/v1/collaborations", { page: page, limit: limit })
    handle_response(response)
  end

  def create_contact(params)
    name = params[:name]
    phone = params[:phone]
    email = params[:email]
    property_id = params[:property_id]
    message = params[:message]
    source = params[:property_id]

    response = @conn.post("/v1/contact_requests",
                          { name: name,
                            phone: phone,
                            email: email,
                            property_id: property_id,
                            message: message,
                            source: source })
    handle_response(response)
  end
end
