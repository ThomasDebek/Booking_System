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

  # Walidacja: koniec po starcie
  def end_after_start
    errors.add(:end_time, "must be after start") if end_time <= start_time
  end

  # Maksymalna długość rezerwacji = 4h
  def max_duration
    errors.add(:base, "Max booking is 4 hours") if (end_time - start_time) > 4.hours
  end

  # Walidacja konfliktów w czasie dla tej samej sali
  def no_time_conflicts
    conflict = room.bookings.active
                   .where.not(id: id)
                   .where("start_time < ? AND end_time > ?", end_time, start_time)

    errors.add(:base, "Room already booked") if conflict.exists?
  end

end
