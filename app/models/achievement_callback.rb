class AchievementCallback < ApplicationRecord
  self.table_name = 'achievement_callback'
  belongs_to :achievement_request
end
