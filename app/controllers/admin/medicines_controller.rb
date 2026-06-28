class Admin::MedicinesController < Admin::BaseController
  before_action :set_medicine, only: [:show, :edit, :update, :destroy]

  def index
    @medicines = policy_scope(Medicine).by_name
  end

  def show
    authorize @medicine
  end

  def new
    @medicine = Medicine.new
    authorize @medicine
  end

  def create
    @medicine = Medicine.new(medicine_params)
    authorize @medicine
    if @medicine.save
      redirect_to admin_medicines_path, notice: "Medicine added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @medicine
  end

  def update
    authorize @medicine
    @medicine.image.purge if params[:medicine][:remove_image] == "1"
    if @medicine.update(medicine_params)
      redirect_to admin_medicine_path(@medicine), notice: "Medicine updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @medicine
    @medicine.destroy
    redirect_to admin_medicines_path, notice: "Medicine removed."
  rescue ActiveRecord::DeleteRestrictionError
    redirect_to admin_medicine_path(@medicine),
                alert: "Cannot delete: medicine is used in prescriptions."
  end

  private

  def set_medicine
    @medicine = Medicine.find(params[:id])
  end

  def medicine_params
    params.require(:medicine).permit(
      :name, :generic_name, :unit, :category, :stock_quantity, :price_rupees, :active, :image, :image_url
    )
  end
end
