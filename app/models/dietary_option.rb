class DietaryOption < ApplicationRecord
  validates :name, :slug, :position, presence: true
  validates :slug, uniqueness: true

  scope :ordered, -> { order(:position) }
end
