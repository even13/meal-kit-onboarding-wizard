class Onboarding::AddressForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :address_line_1, :string
  attribute :address_line_2, :string
  attribute :city,           :string
  attribute :postcode,       :string
  attribute :country,        :string

  validates :address_line_1, :city, :postcode, presence: true
  validates :country, inclusion: { in: %w[GB IE] }

  def save(onboarding)
    return false unless valid?
    onboarding.update!(address_line_1:, address_line_2:, city:, postcode:, country:)
    true
  end
end
