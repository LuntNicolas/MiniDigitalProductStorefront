class Order < ApplicationRecord
  belongs_to :product
  validates :buyer_email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end