class WorkoutLogsController < ApplicationController
  def create
    @workout_log = Current.user.workout_logs.build(workout_log_params)
    max_pos = Current.user.workout_logs.where(performed_on: @workout_log.performed_on).maximum(:position) || 0
    @workout_log.position = max_pos + 1
    if @workout_log.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to daily_workout_path(date: @workout_log.performed_on) }
      end
    else
      redirect_to daily_workout_path(date: @workout_log.performed_on), alert: @workout_log.errors.full_messages.join(", ")
    end
  end

  def show
    @workout_log = Current.user.workout_logs.includes(:exercise, :workout_sets).find(params[:id])
    @workout_set = @workout_log.workout_sets.build
  end

  def destroy
    @workout_log = Current.user.workout_logs.find(params[:id])
    date = @workout_log.performed_on
    @workout_log.destroy
    redirect_to daily_workout_path(date: date), notice: "#{@workout_log.exercise.name}の記録を削除しました。"
  end

  def move_up
    @workout_log = Current.user.workout_logs.find(params[:id])
    swap_with = Current.user.workout_logs
      .where(performed_on: @workout_log.performed_on)
      .where("position < ?", @workout_log.position)
      .order(position: :desc).first

    swap_positions(@workout_log, swap_with) if swap_with
    redirect_to daily_workout_path(date: @workout_log.performed_on)
  end

  def move_down
    @workout_log = Current.user.workout_logs.find(params[:id])
    swap_with = Current.user.workout_logs
      .where(performed_on: @workout_log.performed_on)
      .where("position > ?", @workout_log.position)
      .order(position: :asc).first

    swap_positions(@workout_log, swap_with) if swap_with
    redirect_to daily_workout_path(date: @workout_log.performed_on)
  end

  def weight_level_update
    @workout_log = Current.user.workout_logs.find(params[:id])

    if @workout_log.update(
      params.require(:workout_log).permit(
        :low_weight,
        :medium_weight,
        :high_weight
        )
      )
      head :ok
    else
      Rails.logger.debug @workoout_log.errors.full_messages
      head :unprocessable_entity
    end
  end

  private
  def workout_log_params
    params.require(:workout_log).permit( :exercise_id, :performed_on , :low_weight, :medium_weight, :high_weight)
  end

  def swap_positions(a, b)
    a_pos = a.position
    a.update_column(:position, b.position)
    b.update_column(:position, a_pos)
  end
end
