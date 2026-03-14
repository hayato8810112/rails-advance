class CreateParticipants < ActiveRecord::Migration[7.2]
  def change
    create_table :participants do |t|
      t.string :name
      t.string :department
      t.string :email
      t.string :notes

      t.timestamps
    end
  end
end
