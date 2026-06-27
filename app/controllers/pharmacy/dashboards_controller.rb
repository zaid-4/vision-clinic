class Pharmacy::DashboardsController < Pharmacy::BaseController
  def show
    @pending_count  = Prescription.pending.count
    @medicines_count = Medicine.active.count
    @low_stock_count = Medicine.active.in_stock.where("stock_quantity < 10").count
  end
end
