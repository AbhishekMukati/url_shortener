module Api
  module V1
    class ShortUrlsController < ApplicationController
      before_action :authenticate_api_user!

      def create
        original = params.require(:original_url)
        short = ShortUrl.new(original_url: original)
        if short.save
          render json: { short_url: short_url(short.short_code), short_code: short.short_code }, status: :created
        else
          render json: { errors: short.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def default_url_options
        { host: request.base_url }
      end
      
      def authenticate_api_user!
        auth_header = request.headers['Authorization']
        token = auth_header&.split(' ')&.last
        @api_user = User.find_by(api_token: token)
        render json: { error: 'Unauthorized' }, status: :unauthorized unless @api_user
      end
    end
  end
end
