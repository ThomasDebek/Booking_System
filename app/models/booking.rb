class Booking < ApplicationRecord
  belongs_to :room
  belongs_to :user   # <- poprawnie, bez nawiasów

  enum status: { pending: 0, approved: 1, cancelled: 2 }

  validates :start_time, :end_time, presence: true
  validate :end_after_start
  validate :max_duration
  validate :no_time_conflicts

  private

  def end_after_start
    errors.add(:end_time, "must be after start") if end_time <= start_time
  end

  def max_duration
    errors.add(:base, "Max booking is 4 hours") if (end_time - start_time) > 4.hours
  end

  def no_time_conflicts
    conflict = room.bookings.active
                   .where.not(id: id)
                   .where("start_time < ? AND end_time > ?", end_time, start_time)
    errors.add(:base, "Room already booked") if conflict.exists?
  end

  def self.active
    where(status: [:pending, :approved])
  end
end