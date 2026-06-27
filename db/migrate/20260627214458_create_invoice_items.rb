class CreateInvoiceItems < ActiveRecord::Migration[8.0]
  def change
    create_table :invoice_items do |t|
      t.references :invoice,          null: false, foreign_key: true
      t.string     :description,      null: false
      t.integer    :quantity,         default: 1,  null: false
      t.integer    :unit_price_cents, default: 0,  null: false
      t.integer    :total_cents,      default: 0,  null: false

      t.timestamps
    end
  end
end
