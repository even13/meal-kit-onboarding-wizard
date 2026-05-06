RSpec.describe Onboarding::AddressForm, type: :model do
  subject do
    described_class.new(address_line_1: "1 Food Street", city: "London", postcode: "EC1A 1BB", country: "GB")
  end

  describe "validations" do
    it { is_expected.to be_valid }
    it { is_expected.to validate_presence_of(:address_line_1) }
    it { is_expected.to validate_presence_of(:city) }
    it { is_expected.to validate_presence_of(:postcode) }

    it { is_expected.to validate_inclusion_of(:country).in_array(%w[GB IE]) }

    it "allows a blank address_line_2" do
      subject.address_line_2 = nil
      expect(subject).to be_valid
    end
  end

  describe "#save" do
    let(:onboarding) { create(:onboarding) }

    it "updates the onboarding with the form data" do
      subject.save(onboarding)
      expect(onboarding.reload).to have_attributes(
        address_line_1: "1 Food Street", city: "London", postcode: "EC1A 1BB"
      )
    end
  end
end
