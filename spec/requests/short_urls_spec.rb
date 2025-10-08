# spec/requests/short_urls_spec.rb
require 'swagger_helper'

RSpec.describe 'ShortUrls API', type: :request do
  path '/short_urls' do
    get('list short_urls') do
      tags 'ShortUrls'
      produces 'application/json'

      response(200, 'successful') do
        run_test!
      end
    end
  end
end
