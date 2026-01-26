Room.destroy_all

p "Creating Rooms..."

Room.create!(name: "Conference A", capacity: 10)
Room.create!(name: "Conference B", capacity: 20)
Room.create!(name: "Meeting Room C", capacity: 5)