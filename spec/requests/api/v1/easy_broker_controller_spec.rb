require "rails_helper"

RSpec.describe "EasyBroker API", type: :request do
  describe "GET /api/v1/easy_broker/collaborations" do
    it "returns collaborations from the service" do
      fake_response = { "page" => 1, "items" => [{ "id" => 10 }] }

      allow_any_instance_of(EasyBrokerApi).to receive(:get_list_collaborations)
          .and_return(fake_response)

      get "/api/v1/easy_broker/collaborations", params: { page: 1 }

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["items"].first["id"]).to eq(10)
    end
  end

  describe "POST /api/v1/easy_broker/add_contact" do
    it "creates a contact using the API service" do
      fake_contact = { "status" => "ok", "id" => 777 }

      allow_any_instance_of(EasyBrokerApi).to receive(:create_contact)
          .and_return(fake_contact)

      post "/api/v1/easy_broker/add_contact", params: {
                                           name: "Gema",
                                           phone: "555",
                                           email: "gema@test.com",
                                           property_id: 123,
                                           message: "Test",
                                           source: "web",
                                         }

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["id"]).to eq(777)
    end
  end
end
