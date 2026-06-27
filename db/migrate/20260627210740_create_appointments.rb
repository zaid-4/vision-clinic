class CreateAppointments < ActiveRecord::Migration[8.0]
  def change
    create_table :appointments do |t|
      t.references :patient_profile, null: false, foreign_key: true
      t.references :doctor_profile, null: false, foreign_key: true
      t.bigint :created_by_id, null: false
      t.datetime :scheduled_at, null: false
      t.integer :duration_minutes, default: 30
      t.integer :status, null: false, default: 0
      t.text :reason
      t.text :notes
      t.datetime :checked_in_at
      t.datetime :completed_at
      t.datetime :cancelled_at

      t.timestamps
    end

    add_index :appointments, :status
    add_index :appointments, :scheduled_at
    add_index :appointments, :created_by_id
  end
end
