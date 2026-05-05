RSpec.describe Address, type: :model do
  describe "validations" do
    subject { build(:address) }

    it { is_expected.to validate_presence_of(:address_line_1) }
    it { is_expected.to validate_presence_of(:city) }
    it { is_expected.to validate_presence_of(:postcode) }
  end

  describe "associations" do
    it { is_expected.to belong_to(:customer) }
  end
end
