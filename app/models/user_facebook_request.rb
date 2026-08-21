class UserFacebookRequest < ApplicationRecord
  self.table_name = 'user_facebook_request'
  belongs_to :user
end
