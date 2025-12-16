class UploadsController < ApplicationController
	def create
    job = UploadJob.create!(
      total_rows: 0,
      processed_rows: 0,
      failed_rows: 0,
      status: "pending",
      error_log: []
    )

    CsvProcessJob.perform_later(job.id, params[:file].path)

    render json: { job_id: job.id }
  end
end
