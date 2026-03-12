require 'rails_helper'

RSpec.describe "Admin::Participants", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/admin/participants/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    it "returns http success" do
      get "/admin/participants/show"
      expect(response).to have_http_status(:success)
    end
  end

end
