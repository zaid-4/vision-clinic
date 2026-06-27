class Pharmacy::MedicinesController < Pharmacy::BaseController
  before_action :set_medicine, only: [:show]

  def index
    @medicines = policy_scope(Medicine).by_name
    authorize Medicine
  end

  def show
    authorize @medicine
  end

  private

  def set_medicine
    @medicine = Medicine.find(params[:id])
  end
end
