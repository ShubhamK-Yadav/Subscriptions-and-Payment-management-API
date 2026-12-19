class ApiToken < ApplicationRecord
  belongs_to :user
  validates :token_digest, presence: true

  def self.generate_for(user:, expires_at: nil)
    raw_string = SecureRandom.hex(32)
    digest = Digest::SHA256.hexdigest(raw_string)

    token = create!(user:, expires_at:, token_digest: digest)
    { "raw_string": raw_string, "token": token }
  end

  def expired?
    expires_at.present? && expires_at < Time.current
  end
end
