class Onboarding::PersonalDetailsForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :first_name, :string
  attribute :last_name,  :string
  attribute :email,      :string
  attribute :phone,      :string

  validates :first_name, :last_name, :phone, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  def save(onboarding)
    return false unless valid?
    onboarding.update!(first_name:, last_name:, email:, phone:)
    true
  end
end
