require 'rails_helper'

RSpec.describe "ShortUrls API", type: :request do
  describe "GET /:short_code" do
    it "redirects to the original URL" do
      short = ShortUrl.create!(original_url: "https://example.com")
      get "/#{short.short_code}"
      expect(response).to have_http_status(:redirect)
    end
  end
end
