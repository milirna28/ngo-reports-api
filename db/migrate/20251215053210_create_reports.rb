class CreateReports < ActiveRecord::Migration[7.2]
  def change
    create_table :reports do |t|
      t.string :ngo_id
      t.string :month
      t.integer :people_helped
      t.integer :events_conducted
      t.decimal :funds_utilized

      t.timestamps
    end
    add_index :reports, [:ngo_id, :month], unique: true
  end
end
