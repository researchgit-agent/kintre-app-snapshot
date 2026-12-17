class DailyWorkoutsController < ApplicationController
  def show
    @date = Date.parse(params[:date])
    @workout_logs = Current.user.workout_logs.includes(:exercise, :workout_sets)
                              .where(performed_on: @date)
                              .order(:position, :created_at)
    @exercises = Exercise.order(:body_part, :name)
  end
end
