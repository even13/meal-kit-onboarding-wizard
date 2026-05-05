class SubscriptionDietaryOption < ApplicationRecord
  belongs_to :subscription
  belongs_to :dietary_option
end
