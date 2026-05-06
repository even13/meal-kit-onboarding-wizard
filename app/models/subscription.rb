class Subscription < ApplicationRecord
  SERVINGS_OPTIONS = [ 2, 4 ].freeze
  MEALS_OPTIONS    = [ 2, 3, 4, 5 ].freeze

  belongs_to :customer
  has_many :subscription_dietary_options, dependent: :destroy
  has_many :dietary_options, through: :subscription_dietary_options

  validates :servings_per_meal, inclusion: { in: SERVINGS_OPTIONS }
  validates :meals_per_week,    inclusion: { in: MEALS_OPTIONS }
end
