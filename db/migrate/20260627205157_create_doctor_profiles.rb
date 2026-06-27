class CreateDoctorProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :doctor_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.string :specialization
      t.string :qualification
      t.text :bio
      t.decimal :consultation_fee, precision: 10, scale: 2
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :doctor_profiles, :active
  end
end
