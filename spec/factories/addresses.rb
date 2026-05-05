FactoryBot.define do
  factory :address do
    association :customer
    address_line_1 { "1 Food Street" }
    address_line_2 { nil }
    city           { "London" }
    postcode       { "EC1A 1BB" }
    country        { "GB" }
  end
end
