class ShortUrl < ApplicationRecord
  validates :original_url, presence: true
  validates :short_code, presence: true, uniqueness: true

  before_validation :ensure_original_url_has_scheme
  before_validation :generate_short_code, on: :create

  private

  def ensure_original_url_has_scheme
    return if original_url.blank?
    uri = URI.parse(original_url) rescue nil
    unless uri && uri.scheme
      self.original_url = "http://#{original_url}"
    end
  end

  def generate_short_code
    return if short_code.present?
    loop do
      candidate = SecureRandom.alphanumeric(6)
      unless ShortUrl.exists?(short_code: candidate)
        self.short_code = candidate
        break
      end
    end
  end
end
