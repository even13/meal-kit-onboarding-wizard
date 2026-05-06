module ApplicationHelper
  def country_name(code)
    Onboarding::AddressForm::COUNTRY_OPTIONS.fetch(code, code)
  end
end
