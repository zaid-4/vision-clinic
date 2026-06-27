class CreatePrescriptions < ActiveRecord::Migration[8.0]
  def change
    create_table :prescriptions do |t|
      t.references :patient_profile, null: false, foreign_key: true
      t.references :doctor_profile,  null: false, foreign_key: true
      t.references :appointment,     null: true,  foreign_key: true
      t.integer    :status,          default: 0,  null: false
      t.text       :notes
      t.datetime   :dispensed_at
      t.references :dispensed_by,    null: true,  foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
