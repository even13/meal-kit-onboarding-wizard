class Customer < ApplicationRecord
  has_one :address, dependent: :destroy
  has_one :subscription, dependent: :destroy

  before_validation { self.email = email.downcase.strip if email.present? }

  validates :first_name, :last_name, :phone, presence: true
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
