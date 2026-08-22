class TemplateVersionPrerequisite < ApplicationRecord
  self.table_name = 'template_version_prerequisite'
  belongs_to :template
  belongs_to :template_version
end
