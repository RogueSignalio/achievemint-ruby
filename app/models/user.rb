class User < ApplicationRecord
  self.table_name = 'user'
  has_many :user_auth_tasks, foreign_key: :user_id
  has_many :user_authority_categories, dependent: :destroy
  has_many :categories, through: :user_authority_categories
end
