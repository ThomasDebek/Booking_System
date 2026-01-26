json.extract! booking, :id, :room_id, :user_id, :start_time, :end_time, :status, :created_at, :updated_at
json.url booking_url(booking, format: :json)
