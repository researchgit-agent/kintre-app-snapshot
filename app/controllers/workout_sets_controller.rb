class WorkoutSetsController < ApplicationController
  def create
    @workout_log = Current.user.workout_logs.find(params[:workout_log_id])
    new_set_number = @workout_log.workout_sets.count + 1

    # 前回の同じ種目のセットデータを参照
    previous_set = find_previous_set(@workout_log.exercise_id, new_set_number)
    Rails.logger.debug "previous_set: #{previous_set.inspect}"
    @workout_set = @workout_log.workout_sets.build(
      set_number: new_set_number,
      weight: previous_set&.weight,
      reps: previous_set&.reps,
      equipment_type: previous_set&.equipment_type
    )

    if @workout_set.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @workout_log }
      end
    else
      redirect_to @workout_log, alert: "セットの追加に失敗しました。"
    end
  end
  
  def bulk_update
    Rails.logger.debug params[:workout_sets].inspect
    return head :bad_request if params[:workout_sets].blank?

    params[:workout_sets].each do |set|
      workout_set = WorkoutSet.find(set[:id])

      unless workout_set.update(
        weight: set[:weight],
        reps: set[:reps],
        equipment_type: set[:equipment_type]
      )
      end
    end

    head :ok
  end

  def update
    @workout_set = WorkoutSet.find(params[:id])

    if @workout_set.update(workout_set_params)
      respond_to do |format|
        format.turbo_stream { head :ok }
        format.html { redirect_to @workout_set.workout_log }
      end
    else
      respond_to do |format|
        format.turbo_stream { head :ok }
        format.html { redirect_to @workout_set.workout_log }
      end
    end
  end

  def destroy
    @workout_set = WorkoutSet.find(params[:id])
    @workout_log = @workout_set.workout_log
    @workout_set.destroy

    @workout_log.workout_sets.order(:set_number).each.with_index(1) do |set, i|
      set.update_column(:set_number, i) if set.set_number != i
    end
    @workout_sets = @workout_log.workout_sets.order(:set_number)

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @workout_log }
    end
  end

  private

  def workout_set_params
    params.expect(workout_set: [ :reps, :weight, :equipment_type ])
  end

  def find_previous_set(exercise_id, set_number)
    previous_log = Current.user.workout_logs
      .where(exercise_id: exercise_id)
      .where.not(id: params[:workout_log_id])
      .order(performed_on: :desc)
      .first
    return nil unless previous_log

    previous_log.workout_sets.find_by(set_number: set_number)
  end
end
