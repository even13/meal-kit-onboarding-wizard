class Subscription < ApplicationRecord
  belongs_to :customer
  has_many :subscription_dietary_options, dependent: :destroy
  has_many :dietary_options, through: :subscription_dietary_options

  validates :servings_per_meal, inclusion: { in: [ 2, 4 ] }
  validates :meals_per_week,    inclusion: { in: [ 2, 3, 4, 5 ] }
end
