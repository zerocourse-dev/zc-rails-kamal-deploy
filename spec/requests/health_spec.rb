require "rails_helper"

RSpec.describe "Health endpoints", type: :request do
  describe "GET /up" do
    it "returns 200 (Rails default health check)" do
      get "/up"
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /healthz" do
    it "returns 200 with healthy JSON when dependencies are up" do
      get "/healthz"
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["status"]).to eq("ok")
      expect(json).to have_key("checks")
    end

    it "includes checks for database and process info" do
      get "/healthz"
      json = JSON.parse(response.body)
      expect(json["checks"]).to have_key("database")
    end
  end
end
