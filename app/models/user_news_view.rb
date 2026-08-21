class UserNewsView < ApplicationRecord
  self.table_name = 'user_news_view'
  belongs_to :user
  belongs_to :news_item
end
