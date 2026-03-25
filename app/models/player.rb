class Player < ApplicationRecord
  belongs_to :team
  belongs_to :position

  validates :name, presence: true
  validates :jersey_number, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :team_id, presence: true
  validates :position_id, presence: true
end