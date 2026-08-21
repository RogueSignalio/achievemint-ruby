class AchievementRequest < ApplicationRecord
  self.table_name = 'achievement_request'
  self.inheritance_column = nil
  has_one :achievement_callback
end
