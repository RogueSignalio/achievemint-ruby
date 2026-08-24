class Message < ApplicationRecord
  self.table_name = 'message'
  has_one :achievement_request
  has_one :message_upload
  has_one :upload, through: :message_upload, source: :upload
  has_many :award_suggestions
end
