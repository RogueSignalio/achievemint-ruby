class Conversation < ApplicationRecord
  self.table_name = 'conversation'
  has_one :achievement_request
  has_many :award_suggestions
end
