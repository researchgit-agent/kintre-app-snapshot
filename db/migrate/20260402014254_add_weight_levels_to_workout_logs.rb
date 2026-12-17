class AddWeightLevelsToWorkoutLogs < ActiveRecord::Migration[8.1]
  def change
    add_column :workout_logs, :low_weight, :float
    add_column :workout_logs, :medium_weight, :float
    add_column :workout_logs, :high_weight, :float
  end
end
