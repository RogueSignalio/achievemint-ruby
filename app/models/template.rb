class Template < ApplicationRecord
  self.table_name = 'template'
  belongs_to :user
  has_many :user_template_views
  has_many :user_views, through: :user_template_views, source: :user
  has_many :user_credibility_votes
  has_many :achievements
  has_many :template_copy_permissions
  has_many :template_versions
  has_many :template_version_prerequisites
  has_many :user_difficulty_votes, class_name: 'DifficultyVote'
  has_many :user_credibility_votes, class_name: 'CredibilityVote'
  has_many :comments
  has_many :credibility_votes
  has_many :difficulty_votes
end
