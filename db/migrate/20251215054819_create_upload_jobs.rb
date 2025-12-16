class CreateUploadJobs < ActiveRecord::Migration[7.2]
  def change
    create_table :upload_jobs do |t|
      t.integer :total_rows
      t.integer :processed_rows
      t.integer :failed_rows
      t.string :status
      t.jsonb :error_log

      t.timestamps
    end
  end
end
