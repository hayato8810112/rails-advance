class AddEventRefToParticipants < ActiveRecord::Migration[7.2]
  def change
    add_reference :participants, :event, null: false, foreign_key: true
  end
end
