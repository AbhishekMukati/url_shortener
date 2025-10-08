class ShortUrlsController < ApplicationController
  def new
    @short_url = ShortUrl.new
  end

  def create
    @short_url = ShortUrl.new(original_url: params[:short_url][:original_url])
    if @short_url.save
      flash[:notice] = "Short URL created: #{short_url_url(@short_url.short_code)}"
      redirect_to new_short_url_path
    else
      flash.now[:alert] = @short_url.errors.full_messages.to_sentence
      render :new, status: :unprocessable_entity
    end
  end
end
