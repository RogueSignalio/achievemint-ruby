class TemplateVersion < ApplicationRecord
  self.table_name = 'template_version'
  has_many :achievements
end
