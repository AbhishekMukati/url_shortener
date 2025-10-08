require 'swagger_helper'

RSpec.describe 'API V1 ShortUrls', type: :request do
  path '/api/v1/short_urls' do
    post 'Create short URL' do
      tags 'ShortUrls'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :Authorization, in: :header, type: :string, description: 'Bearer token'
      parameter name: :payload, in: :body, schema: {
        type: :object,
        properties: { original_url: { type: :string } },
        required: ['original_url']
      }

      let!(:user) { User.create!(email: 'api@example.com', api_token: SecureRandom.hex(16)) }

      response '201', 'created' do
        let(:Authorization) { "Bearer #{user.api_token}" }
        let(:payload) { { original_url: 'https://example.com' } }
        run_test!
      end

      response '401', 'unauthorized' do
        let(:Authorization) { 'Bearer invalid' }
        let(:payload) { { original_url: 'https://example.com' } }
        run_test!
      end
    end
  end
end
