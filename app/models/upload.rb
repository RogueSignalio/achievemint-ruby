class Upload < ApplicationRecord
  self.table_name = 'upload'
  self.inheritance_column = nil
  has_many :template_version_uploads
  has_many :template_versions, through: :template_version_uploads, source: :template_version
  has_one :message_upload
  has_one :message, through: :message_upload, source: :message
end
