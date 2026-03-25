class Position < ApplicationRecord
  has_many :players, dependent: :nullify

  validates :name, presence: true, uniqueness: true
end