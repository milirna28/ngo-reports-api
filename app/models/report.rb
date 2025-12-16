class Report < ApplicationRecord
	validates :ngo_id, :month, presence: true
  validates :people_helped, :events_conducted, numericality: { greater_than_or_equal_to: 0 }
  validates :funds_utilized, numericality: { greater_than_or_equal_to: 0 }
end
