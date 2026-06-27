class CreatePatientProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :patient_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.string :patient_number
      t.date :date_of_birth
      t.integer :gender
      t.text :address
      t.string :emergency_contact_name
      t.string :emergency_contact_phone
      t.string :blood_group
      t.text :notes

      t.timestamps
    end

    add_index :patient_profiles, :patient_number, unique: true
    add_index :patient_profiles, :gender
  end
end
