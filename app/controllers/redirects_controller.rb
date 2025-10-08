class RedirectsController < ApplicationController
  def show
    short = ShortUrl.find_by!(short_code: params[:short_code])
    short.increment!(:visits_count)
    # allow redirect to external URL (Rails 7+ requires allow_other_host for non-local hosts)
    redirect_to short.original_url, allow_other_host: true
  rescue ActiveRecord::RecordNotFound
    render plain: "Short URL not found", status: :not_found
  end
end
