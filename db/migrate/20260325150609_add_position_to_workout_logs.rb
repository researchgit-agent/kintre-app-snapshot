class AddPositionToWorkoutLogs < ActiveRecord::Migration[8.1]
  def change
    add_column :workout_logs, :position, :integer, default: 0
  end
end
