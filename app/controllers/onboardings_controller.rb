class OnboardingsController < ApplicationController
  before_action :load_onboarding,      only: [:summary, :confirm]
  before_action :load_dietary_options, only: [:summary, :confirm]

  def new
  end

  def create
    onboarding = Onboarding.create!
    redirect_to onboarding_step_path(onboarding, 1)
  end

  def summary
  end

  def confirm
    if @onboarding.promote!
      redirect_to summary_onboarding_path(@onboarding)
    else
      render :summary, status: :unprocessable_content
    end
  end

  private

  def load_onboarding
    @onboarding = Onboarding.find_by!(token: params[:id])
  end

  def load_dietary_options
    @dietary_options = @onboarding.dietary_options.ordered
  end
end
