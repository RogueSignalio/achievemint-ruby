class UserCredibility < ApplicationRecord
  self.table_name = 'user_credibility'
  belongs_to :user
  belongs_to :category
end
