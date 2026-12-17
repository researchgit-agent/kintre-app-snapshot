class ExercisesController < ApplicationController
  def index
    @exercises = Exercise.order(:body_part, :name)
  end

  def new
    @exercise = Exercise.new
  end

  def create
    @exercise = Exercise.new(exercise_params)
    @exercise.equipment_types = @exercise.equipment_types&.reject(&:blank?) || []
    if @exercise.save
      redirect_to exercises_path, notice: "種目「#{@exercise.name}」を登録しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @exercise = Exercise.find(params[:id])
  end

  def update
    @exercise = Exercise.find(params[:id])
    @exercise.assign_attributes(exercise_params)
    @exercise.equipment_types = @exercise.equipment_types&.reject(&:blank?) || []
    if @exercise.save
      redirect_to exercises_path, notice: "種目「#{@exercise.name}」を更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @exercise = Exercise.find(params[:id])
    if @exercise.destroy
      redirect_to exercises_path, notice: "種目「#{@exercise.name}」を削除しました。"
    else
      redirect_to exercises_path, alert: "この種目にはトレーニング記録があるため削除できません。"
    end
  end

  private

  def exercise_params
    params.permit(exercise: [ :name, :body_part, equipment_types: [] ]).require(:exercise)
  end
end
