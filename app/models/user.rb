class User < ApplicationRecord
   has_secure_password
   validates :email_address, presence: true, uniqueness: true
   has_many :api_tokens, dependent: :destroy

   normalizes :email_address, with: ->(e) { e.strip.downcase }
end
