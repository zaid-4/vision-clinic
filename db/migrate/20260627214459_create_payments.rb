class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments do |t|
      t.references :invoice,         null: false, foreign_key: true
      t.integer    :amount_cents,    default: 0,  null: false
      t.integer    :payment_method,  default: 0,  null: false
      t.text       :notes
      t.datetime   :paid_at,         null: false
      t.references :recorded_by,     null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
