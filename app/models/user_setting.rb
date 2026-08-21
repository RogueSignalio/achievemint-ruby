class UserSetting < ApplicationRecord
  self.table_name = 'user_setting'
  belongs_to :user
end
