class CreatePatientRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :patient_records do |t|
      t.references :patient_profile, null: false, foreign_key: true
      t.references :doctor_profile,  null: false, foreign_key: true
      t.references :appointment,     null: true,  foreign_key: true
      t.string  :chief_complaint,    null: false
      t.string  :diagnosis,          null: false
      t.text    :examination_notes
      t.string  :visit_type,         default: "consultation"

      t.timestamps
    end
  end
end
