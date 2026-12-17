class WorkoutSet < ApplicationRecord
  belongs_to :workout_log

  validates :set_number, presence: true, numericality: { greater_than: 0 }
  validates :reps, numericality: { greater_than: 0 }, allow_nil: true
  validates :weight, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
