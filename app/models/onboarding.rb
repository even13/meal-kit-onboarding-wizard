class Onboarding < ApplicationRecord
  belongs_to :customer, optional: true
  has_many :onboarding_dietary_options, dependent: :destroy
  has_many :dietary_options, through: :onboarding_dietary_options

  before_create  { self.token ||= SecureRandom.hex(16) }
  before_validation { self.email = email.downcase.strip if email.present? }

  scope :complete,   -> { where.not(completed_at: nil) }
  scope :incomplete, -> { where(completed_at: nil) }

  def to_param
    token
  end

  def promote!
    return true if completed_at.present?

    ActiveRecord::Base.transaction do
      customer = Customer.create!(first_name:, last_name:, email:, phone:)
      customer.create_address!(address_line_1:, address_line_2:, city:, postcode:, country:)
      subscription = customer.create_subscription!(servings_per_meal:, meals_per_week:)
      subscription.dietary_options = dietary_options
      update!(completed_at: Time.current, customer:)
    end

    true
  rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotUnique => e
    errors.add(:base, e.message)
    false
  end
end
