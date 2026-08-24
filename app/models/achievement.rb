class Achievement < ApplicationRecord
  self.table_name = 'achievement'
  belongs_to :user
  belongs_to :template
  belongs_to :template_version
  has_one :achievement_request
  has_many :comments
end
