json.extract! participant, :id, :name, :department, :email, :notes, :created_at, :updated_at
json.url participant_url(participant, format: :json)
