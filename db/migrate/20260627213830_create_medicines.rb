class CreateMedicines < ActiveRecord::Migration[8.0]
  def change
    create_table :medicines do |t|
      t.string  :name,           null: false
      t.string  :generic_name
      t.string  :unit,           default: "tablet"
      t.string  :category
      t.integer :stock_quantity, default: 0, null: false
      t.boolean :active,         default: true, null: false

      t.timestamps
    end

    add_index :medicines, :name
  end
end
