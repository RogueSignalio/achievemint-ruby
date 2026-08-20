class UserAuthToken < ApplicationRecord
  self.table_name = 'user_auth_token'
  belongs_to :user, foreign_key: :user_id
end
