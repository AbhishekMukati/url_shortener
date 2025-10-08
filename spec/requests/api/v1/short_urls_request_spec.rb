require 'rails_helper'

RSpec.describe "API::V1::ShortUrls", type: :request do
  let!(:user) { User.find_or_create_by!(email: "api@example.com") }

  it "returns 401 without token" do
    post "/api/v1/short_urls", params: { original_url: "https://example.com" }
    expect(response).to have_http_status(:unauthorized)
  end

  it "creates short url with valid token" do
    headers = { "Authorization" => "Bearer #{user.api_token}" }
    post "/api/v1/short_urls", params: { original_url: "https://example.com" }, headers: headers
    expect(response).to have_http_status(:created)
    body = JSON.parse(response.body)
    expect(body["short_url"]).to be_present
    expect(body["short_code"]).to be_present
  end
end
