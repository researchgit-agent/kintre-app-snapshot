class ChangeWorkoutSetsAllowNulls < ActiveRecord::Migration[8.1]
  def change
    change_column_null :workout_sets, :weight, true
    change_column_null :workout_sets, :reps, true
  end
end
