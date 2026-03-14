class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

   enum role: [:user, :admin]
   after_initialize :set_default_role, :if => :new_record?
   def set_default_role
    self.role ||= :admin
   end
   has_many :events, through: :participants
   has_many :events
   validates :email, :password, presence: true
end
