class TemplateVersion < ApplicationRecord
  self.table_name = 'template_version'
  has_many :achievements
  has_many :achievement_requests
  belongs_to :template
end
