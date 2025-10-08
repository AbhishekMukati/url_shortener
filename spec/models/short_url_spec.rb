require 'rails_helper'

RSpec.describe ShortUrl, type: :model do
  it "generates a short_code on create" do
    s = ShortUrl.create!(original_url: "https://example.com")
    expect(s.short_code).to be_present
    expect(s.short_code.length).to eq(6)
  end

  it "normalizes URL without scheme" do
    s = ShortUrl.create!(original_url: "example.com")
    expect(s.original_url).to start_with("http")
  end
end
