class WorkoutLog < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :exercise
  has_many :workout_sets, dependent: :destroy

  validates :performed_on, presence: true
  validates :exercise_id, uniqueness: { scope: [ :performed_on, :user_id ], message: "はこの日付で既に記録されています" }
end
