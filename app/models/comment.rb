class Comment < ApplicationRecord
  self.table_name = 'comment'
  belongs_to :achievement
  belongs_to :template
  belongs_to :user
  has_many :children, class_name: 'Comment', foreign_key: 'parent_id'
  belongs_to :parent, class_name: 'Comment', optional: true
end
