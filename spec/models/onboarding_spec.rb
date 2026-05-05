RSpec.describe Onboarding, type: :model do
  describe "token generation" do
    it "generates a token on create" do
      onboarding = create(:onboarding)
      expect(onboarding.token).to be_present
    end

    it "does not overwrite an existing token" do
      onboarding = create(:onboarding, token: "mytoken")
      expect(onboarding.token).to eq("mytoken")
    end
  end

  describe "#to_param" do
    it "returns the token" do
      onboarding = build(:onboarding, token: "abc123")
      expect(onboarding.to_param).to eq("abc123")
    end
  end

  describe "scopes" do
    let!(:complete)   { create(:onboarding, :complete_data, completed_at: 1.hour.ago) }
    let!(:incomplete) { create(:onboarding) }

    it "complete returns onboardings with completed_at set" do
      expect(Onboarding.complete).to contain_exactly(complete)
    end

    it "incomplete returns onboardings without completed_at" do
      expect(Onboarding.incomplete).to contain_exactly(incomplete)
    end
  end

  describe "#promote!" do
    subject(:onboarding) { create(:onboarding, :complete_data) }

    context "with valid data" do
      it "creates a customer" do
        expect { onboarding.promote! }.to change(Customer, :count).by(1)
      end

      it "creates an address and subscription for the customer" do
        onboarding.promote!
        customer = onboarding.reload.customer
        expect(customer.address).to be_present
        expect(customer.subscription).to be_present
      end

      it "copies dietary options to the subscription" do
        vegetarian = create(:dietary_option, slug: "vegetarian")
        onboarding.dietary_options << vegetarian

        onboarding.promote!

        expect(onboarding.reload.customer.subscription.dietary_options).to contain_exactly(vegetarian)
      end

      it "sets completed_at" do
        expect { onboarding.promote! }.to change { onboarding.reload.completed_at }.from(nil)
      end

      it "links the customer to the onboarding" do
        onboarding.promote!
        expect(onboarding.reload.customer).to be_a(Customer)
      end

      it "returns true" do
        expect(onboarding.promote!).to be true
      end
    end

    context "when already completed" do
      before { onboarding.update!(completed_at: 1.hour.ago) }

      it "is idempotent — does not create another customer" do
        expect { onboarding.promote! }.not_to change(Customer, :count)
      end

      it "returns true" do
        expect(onboarding.promote!).to be true
      end
    end

    context "with invalid data" do
      before { onboarding.update_column(:email, nil) }

      it "returns false" do
        expect(onboarding.promote!).to be false
      end

      it "adds an error" do
        onboarding.promote!
        expect(onboarding.errors[:base]).to be_present
      end

      it "rolls back — does not create a customer" do
        expect { onboarding.promote! }.not_to change(Customer, :count)
      end
    end

    context "when the email is already taken by another customer" do
      before { create(:customer, email: onboarding.email) }

      it "returns false" do
        expect(onboarding.promote!).to be false
      end

      it "adds an error" do
        onboarding.promote!
        expect(onboarding.errors[:base]).to be_present
      end

      it "rolls back — does not create a second customer" do
        expect { onboarding.promote! }.not_to change(Customer, :count)
      end
    end
  end
end
