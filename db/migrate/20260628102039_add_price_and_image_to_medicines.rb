class AddPriceAndImageToMedicines < ActiveRecord::Migration[8.0]
  def change
    add_column :medicines, :price_cents, :integer, default: 0, null: false
  end
end
