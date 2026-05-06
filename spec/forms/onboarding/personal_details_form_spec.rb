RSpec.describe Onboarding::PersonalDetailsForm, type: :model do
  subject do
    described_class.new(first_name: "Jane", last_name: "Doe",
                        email: "jane@example.com", phone: "07700900000")
  end

  describe "validations" do
    it { is_expected.to be_valid }
    it { is_expected.to validate_presence_of(:first_name) }
    it { is_expected.to validate_presence_of(:last_name) }
    it { is_expected.to validate_presence_of(:phone) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to allow_value("valid@example.com").for(:email) }
    it { is_expected.not_to allow_value("not-an-email").for(:email) }
  end

  describe "#save" do
    let(:onboarding) { create(:onboarding) }

    it "updates the onboarding with the form data" do
      subject.save(onboarding)
      expect(onboarding.reload).to have_attributes(
        first_name: "Jane", last_name: "Doe",
        email: "jane@example.com", phone: "07700900000"
      )
    end

    it "returns false and does not update when invalid" do
      form = described_class.new(first_name: "")
      expect(form.save(onboarding)).to be false
      expect(onboarding.reload.first_name).to be_nil
    end
  end
end
