class CalendarController < ApplicationController
  def index
    @year = (params[:year] || Date.current.year).to_i
    @month = (params[:month] || Date.current.month).to_i
    @date = Date.new(@year, @month, 1)

    first_day = @date.beginning_of_month
    last_day = @date.end_of_month
    @start_date = first_day.beginning_of_week(:sunday)
    @end_date = last_day.end_of_week(:sunday)

    @weeks = (@start_date..@end_date).to_a.each_slice(7).to_a

    logs = Current.user.workout_logs.includes(:exercise)
                       .where(performed_on: @start_date..@end_date)
    @logs_by_date = logs.group_by(&:performed_on)

    @prev_month = @date - 1.month
    @next_month = @date + 1.month
  end
end
