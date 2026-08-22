class AchievementRequest < ApplicationRecord
  self.table_name = 'achievement_request'
  self.inheritance_column = nil
  has_one :achievement_callback
  belongs_to :user
  belongs_to :author, class_name: 'User', foreign_key: 'template_author_id'
  belongs_to :conversation
  belongs_to :message
  belongs_to :achievement
  belongs_to :template_version
end
