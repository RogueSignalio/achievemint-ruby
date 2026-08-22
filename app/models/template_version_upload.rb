class TemplateVersionUpload < ApplicationRecord
  self.table_name = 'template_version_upload'
  belongs_to :upload
  belongs_to :template_version
end
