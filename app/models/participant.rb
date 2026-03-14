class Participant < ApplicationRecord
  belongs_to :event
  validates :email, :name, :department, presence: true
end
