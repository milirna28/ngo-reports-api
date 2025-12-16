require "csv"

class CsvUploadJob < ApplicationJob
  queue_as :default

  def perform(file_path, job_id)
    rows = CSV.read(file_path, headers: true)
    job = JobStatus.find_by(job_id: job_id)
    job.update(total: rows.size, processed: 0, status: "processing")

    rows.each_with_index do |row, index|
      begin
        Report.create!(
          ngo_id: row["ngo_id"],
          month: row["month"],
          people_helped: row["people_helped"].to_i,
          events_conducted: row["events_conducted"].to_i,
          funds_utilized: row["funds_utilized"].to_i
        )
      rescue => e
        job.update(errors: e.message)
      ensure
        job.update(processed: index + 1)
      end
    end

    job.update(status: "completed")
  end
end
