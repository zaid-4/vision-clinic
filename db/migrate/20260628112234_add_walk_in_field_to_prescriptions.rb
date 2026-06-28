class AddWalkInFieldToPrescriptions < ActiveRecord::Migration[8.0]
  def change
    add_column :prescriptions, :walk_in_patient_name, :string
    change_column_null :prescriptions, :patient_profile_id, true
  end
end
