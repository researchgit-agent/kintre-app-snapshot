class AddEquipmentTypes < ActiveRecord::Migration[8.1]
  def change
    add_column :exercises, :equipment_types, :text
    add_column :workout_sets, :equipment_type, :string
  end
end
