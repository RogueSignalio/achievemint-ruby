class Category < ApplicationRecord
  self.table_name = 'category'
  has_many :user_authority_categories, dependent: :destroy
  has_many :users, through: :user_authority_categories
  has_many :user_credibility_votes
  has_many :user_credibility
  has_many :user_authority_category_settings
  has_many :template_version_categories
  has_many :template_versions, through: :template_version_categories
  has_many :category_popularities
end
