class MessageUpload < ApplicationRecord
  self.table_name = 'message_upload'
  belongs_to :upload
  belongs_to :message
end
