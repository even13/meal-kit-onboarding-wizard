class Address < ApplicationRecord
  belongs_to :customer

  validates :address_line_1, :city, :postcode, presence: true
end
