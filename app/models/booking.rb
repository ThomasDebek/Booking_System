class Booking < ApplicationRecord
  belongs_to :room
  belongs_to :user


  enum status: { pending: 0, approved: 1, cancelled: 2 }

  validates :start_time, :end_time, presence: true
  validate :end_after_start
  validate :max_duration
  validate :no_time_conflicts

  scope :active, -> { where(status: [:pending, :approved]) }

  private

  def end_after_start
    return if start_time.blank? || end_time.blank?
    errors.add(:end_time, "must be after start time") if end_time <= start_time
  end

  def max_duration
    return if start_time.blank? || end_time.blank?
    errors.add(:base, "Max booking duration is 4 hours") if (end_time - start_time) > 4.hours
  end
  
  def no_time_conflicts
    return if start_time.blank? || end_time.blank?

    conflicts = room.bookings.active
                    .where.not(id: id)
                    .where("start_time < ? AND end_time > ?", end_time, start_time)

    if conflicts.exists?
      errors.add(:base, "This room is already booked for that time")
    end
  end
end