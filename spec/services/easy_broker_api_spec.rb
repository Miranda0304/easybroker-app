require "spec_helper"
require "webmock/rspec"
require_relative "../../app/services/easy_broker_api"

RSpec.describe EasyBrokerApi do
  let(:api) do
    EasyBrokerApi.new(
      base_url: "https://easybreakdance.com",
      api_key: "test_key",
    )
  end

  describe "#get_list_collaborations" do
    it "returns collaborations when API responds successfully" do
      stub_request(:get, "https://easybreakdance.com/v1/collaborations")
        .with(query: { page: 1, limit: 10 })
        .to_return(
          status: 200,
          body: { data: ["item1", "item2"] }.to_json,
          headers: { "Content-Type": "application/json" },
        )

      response = api.get_list_collaborations({})

      expect(response["data"]).to eq(["item1", "item2"])
    end

    it "raises an error when API returns failure" do
      stub_request(:get, "https://easybreakdance.com/v1/collaborations")
        .with(query: { page: 1, limit: 10 })
        .to_return(
          status: 400,
          body: { error: "Bad request" }.to_json,
          headers: { "Content-Type": "application/json" },
        )

      expect {
        api.get_list_collaborations({})
      }.to raise_error(StandardError, /EasyBroker API Error/)
    end
  end

  describe "#create_contact" do
    let(:valid_params) do
      {
        name: "Contact test",
        phone: "XXXXXXXX",
        email: "test@mail.com",
        property_id: "PROP",
        message: "I am interested",
        source: "PROP",
      }
    end

    it "creates a contact successfully" do
      stub_request(:post, "https://easybreakdance.com/v1/contact_requests")
        .with(
          body: {
            name: "Contact test",
            phone: "XXXXXXXX",
            email: "test@mail.com",
            property_id: "PROP",
            message: "I am interested",
            source: "PROP",
          }.to_json,
        )
        .to_return(
          status: 200,
          body: { success: true }.to_json,
          headers: { "Content-Type": "application/json" },
        )

      response = api.create_contact(valid_params)

      expect(response["success"]).to eq(true)
    end
  end
end
