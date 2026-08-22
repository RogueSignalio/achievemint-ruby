class Message < ApplicationRecord
  self.table_name = 'message'
  has_one :achievement_request
end
