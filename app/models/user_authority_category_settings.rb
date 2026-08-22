class UserAuthorityCategorySettings < ApplicationRecord
  self.table_name = 'user_authority_category_settings'
  belongs_to :user
  belongs_to :category
end
