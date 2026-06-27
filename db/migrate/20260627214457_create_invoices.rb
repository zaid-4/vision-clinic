class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.references :patient_profile, null: false, foreign_key: true
      t.references :appointment,     null: true,  foreign_key: true
      t.integer    :status,          default: 0,  null: false
      t.integer    :subtotal_cents,  default: 0,  null: false
      t.integer    :discount_cents,  default: 0,  null: false
      t.integer    :total_cents,     default: 0,  null: false
      t.text       :notes
      t.datetime   :issued_at
      t.references :created_by,      null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
