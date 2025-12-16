require "csv"

class CsvProcessJob < ApplicationJob
  queue_as :default

  def perform(job_id, file_path)
    job = UploadJob.find(job_id)
    job.update(status: "processing")

    rows = CSV.read(file_path, headers: true)
    job.update(total_rows: rows.size)

    rows.each do |row|
      begin
        Report.create!(
          ngo_id: row["ngo_id"],
          month: row["month"],
          people_helped: row["people_helped"],
          events_conducted: row["events_conducted"],
          funds_utilized: row["funds_utilized"]
        )
        job.increment!(:processed_rows)
      rescue => e
        job.increment!(:failed_rows)
        job.error_log << { row: row.to_h, error: e.message }
        job.save
      end
    end

    job.update(status: "completed")
  end
end
