# class ReportsController < ApplicationController
#   def create
#     report = Report.new(report_params)
#     if report.save
#       render json: { status: "success", report: report }, status: :created
#     else
#       render json: { status: "error", errors: report.errors.full_messages }, status: :unprocessable_entity
#     end
#   end

#   private

#   def report_params
#     params.permit(:ngo_id, :month, :people_helped, :events_conducted, :funds_utilized)
#   end
# end
class ReportsController < ApplicationController

	def upload
	  job_id = SecureRandom.uuid
	  JobStatus.create!(
	    job_id: job_id,
	    status: "queued",
	    processed: 0,
	    total: 0
	  )

	  CsvUploadJob.perform_later(params[:file].path, job_id)
	  render json: { job_id: job_id }
	end

	def job_status
	  job = JobStatus.find_by(job_id: params[:id])
	  render json: job
	end

  def create
    report = Report.new(report_params)

    if report.save
      render json: report, status: :created
    else
      render json: { errors: report.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def report_params
    params.require(:report).permit(
      :ngo_id,
      :month,
      :people_helped,
      :events_conducted,
      :funds_utilized
    )
  end
end

