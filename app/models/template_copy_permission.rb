class TemplateCopyPermission < ApplicationRecord
  self.table_name = 'template_copy_permission'
  belongs_to :user
  belongs_to :template
end
