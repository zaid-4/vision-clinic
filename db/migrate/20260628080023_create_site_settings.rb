class CreateSiteSettings < ActiveRecord::Migration[8.0]
  def change
    create_table :site_settings do |t|
      t.string :key,          null: false
      t.text   :value
      t.string :setting_type, default: "string", null: false

      t.timestamps
    end
    add_index :site_settings, :key, unique: true
  end
end
