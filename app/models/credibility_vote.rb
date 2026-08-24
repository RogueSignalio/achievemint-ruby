class CredibilityVote < ApplicationRecord
  self.table_name = 'credibility_vote'
  belongs_to :user
  belongs_to :template
end
