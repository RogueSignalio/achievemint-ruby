class UserProfile < ApplicationRecord
  self.table_name = 'user_profile'
  belongs_to :user
end
