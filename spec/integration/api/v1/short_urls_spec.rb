require 'swagger_helper'

RSpec.describe 'API V1 ShortUrls', type: :request do
  path '/api/v1/short_urls' do
    post 'Create short URL' do
      tags 'ShortUrls'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :payload, in: :body, schema: {
        type: :object,
        properties: { original_url: { type: :string } },
        required: ['original_url']
      }

      security [ bearerAuth: [] ]

      response '201', 'created' do
        let(:payload) { { original_url: 'https://example.com' } }
        let(:Authorization) { "Bearer #{User.first.api_token}" }
        run_test!
      end

      response '401', 'unauthorized' do
        let(:payload) { { original_url: 'https://example.com' } }
        let(:Authorization) { 'Bearer wrong-token' }
        run_test!
      end
    end
  end
end
