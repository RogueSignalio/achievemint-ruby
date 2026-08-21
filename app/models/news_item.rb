class NewsItem < ApplicationRecord
  self.table_name = 'news_item'
  self.inheritance_column = nil
  has_many :user_news_views
  has_many :users, through: :user_news_views
end
