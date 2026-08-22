class TemplateVersionFavorite < ApplicationRecord
  self.table_name = 'template_version_favorite'
  belongs_to :template_version
  belongs_to :user
end
