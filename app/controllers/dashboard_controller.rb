# class DashboardController < ApplicationController
# 	def index
#     month = params[:month]

#     data = Report.where(month: month)
#       .select(
#         "COUNT(DISTINCT ngo_id) as total_ngos,
#          SUM(people_helped) as total_people,
#          SUM(events_conducted) as total_events,
#          SUM(funds_utilized) as total_funds"
#       )
#       .take

#     render json: data
#   end
# end

class DashboardController < ApplicationController
  def index
    month = params[:month]

    reports = Report.where(month: month)

    render json: {
      total_ngos_reporting: reports.select(:ngo_id).distinct.count,
      total_people_helped: reports.sum(:people_helped),
      total_events_conducted: reports.sum(:events_conducted),
      total_funds_utilized: reports.sum(:funds_utilized)
    }
  end
end
