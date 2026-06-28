class CreateServices < ActiveRecord::Migration[8.0]
  def change
    create_table :services do |t|
      t.string  :title,       null: false
      t.string  :subtitle
      t.text    :description
      t.string  :icon,        default: "bi-eye", null: false
      t.boolean :published,   default: false, null: false
      t.integer :position,    default: 0, null: false
      t.string  :slug,        null: false

      t.timestamps
    end
    add_index :services, :slug, unique: true
    add_index :services, :published
    add_index :services, :position
  end
end
