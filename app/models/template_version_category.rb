class TemplateVersionCategory < ApplicationRecord
  self.table_name = 'template_version_category'
  belongs_to :template_version
  belongs_to :category
end
