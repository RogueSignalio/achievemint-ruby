class TemplateVersion < ApplicationRecord
  self.table_name = 'template_version'
  has_many :achievements
  has_many :achievement_requests
  belongs_to :template
  has_many :template_version_categories
  has_many :categories, through: :template_version_categories
end
