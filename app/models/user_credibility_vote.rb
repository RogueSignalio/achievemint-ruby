class UserCredibilityVote < ApplicationRecord
  self.table_name = 'user_credibility_vote'
  belongs_to :voter, class_name: 'User', foreign_key: 'voter_id'
  belongs_to :user, class_name: 'User', foreign_key: 'user_id'
  belongs_to :category
  belongs_to :template
end
