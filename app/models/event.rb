class Event < ApplicationRecord
  has_many :participants, dependent: :destroy
  validates :title, :date, :description, presence: true
end
