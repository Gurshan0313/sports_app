require 'csv'

# Clear existing data
Team.destroy_all
Player.destroy_all
Position.destroy_all

# --- Data Source 1: CSV for Positions ---
puts "Seeding positions from CSV..."
csv_path = Rails.root.join('db', 'positions.csv')
CSV.foreach(csv_path, headers: true) do |row|
  Position.create!(name: row['name'])
end
puts "Created #{Position.count} positions."

# --- Data Source 2: Faker for Teams and Players ---
puts "Seeding teams and players with Faker..."

# Create 20 unique team names
teams = []
team_names = []
while teams.size < 20
  name = Faker::Sports::Football.team
  unless team_names.include?(name)
    team_names << name
    teams << Team.create!(name: name)
  end
end
puts "Created #{teams.count} teams."

# Create 180 players
players_count = 180
players_count.times do |i|
  Player.create!(
    name: Faker::Name.name,
    jersey_number: rand(1..99),
    description: i % 5 == 0 ? Faker::Lorem.sentence : nil,
    team: teams.sample,
    position: Position.all.sample
  )
end
puts "Created #{Player.count} players."

puts "Seeding completed. Total rows: #{Team.count + Position.count + Player.count}"