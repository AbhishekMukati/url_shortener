FactoryBot.define do
  factory :short_url do
    original_url { "MyString" }
    short_code { "MyString" }
    visits_count { 1 }
  end
end
