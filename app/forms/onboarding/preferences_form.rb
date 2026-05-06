class Onboarding::PreferencesForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :servings_per_meal, :integer
  attribute :meals_per_week,    :integer
  attr_accessor :dietary_option_ids

  validates :servings_per_meal, inclusion: { in: Subscription::SERVINGS_OPTIONS }
  validates :meals_per_week,    inclusion: { in: Subscription::MEALS_OPTIONS }

  def initialize(attrs = {})
    @dietary_option_ids = []
    super
  end

  def save(onboarding)
    return false unless valid?
    ActiveRecord::Base.transaction do
      onboarding.update!(servings_per_meal:, meals_per_week:)
      onboarding.dietary_option_ids = Array(dietary_option_ids).reject(&:blank?).map(&:to_i)
    end
    true
  end
end
