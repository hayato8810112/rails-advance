class Event < ApplicationRecord
  has_many :participants, dependant: :destroy
end
