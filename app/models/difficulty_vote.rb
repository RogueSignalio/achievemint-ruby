class DifficultyVote < ApplicationRecord
  self.table_name = 'difficulty_vote'
  belongs_to :user
  belongs_to :template
end
