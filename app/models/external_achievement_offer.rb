class ExternalAchievementOffer < ApplicationRecord
  self.table_name = 'external_achievement_offer'
  self.inheritance_column = nil
  belongs_to :user
  belongs_to :template_version
end
