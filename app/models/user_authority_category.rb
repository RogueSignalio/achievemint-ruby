class UserAuthorityCategory < ApplicationRecord
  self.table_name = 'user_authority_category'
  belongs_to :user
  belongs_to :category
end
