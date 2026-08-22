class AuthAssignment < ApplicationRecord
  self.table_name = 'auth_assignment'
  belongs_to :user, foreign_key: :userid
end
