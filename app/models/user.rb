class User < ApplicationRecord
  self.table_name = 'user'

  before_save :set_created

  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  has_many :user_auth_tokens, foreign_key: :user_id
  has_many :user_auth_tasks, foreign_key: :user_id
  has_many :user_authority_categories, dependent: :destroy
  has_many :categories, through: :user_authority_categories
  has_many :templates, foreign_key: :user_id
  has_many :user_template_views
  has_many :viewed_templates, through: :user_template_views, source: :template
  has_many :given_credibility_votes, class_name: 'UserCredibilityVote', foreign_key: 'voter_id'
  has_many :received_credibility_votes, class_name: 'UserCredibilityVote', foreign_key: 'user_id'
  has_many :user_credibility
  has_many :user_credibility_votes
  has_many :user_facebook_requests
  has_many :user_news_views
  has_many :news_items, through: :user_news_views
  has_one :profile, class_name: 'UserProfile'
  has_many :settings, class_name: 'UserSetting'
  has_many :achievements
  has_many :achievement_requests
  has_many :authored_achievement_requests, class_name: 'AchievementRequest', foreign_key: 'template_author_id'
  has_one :auth_assignment, foreign_key: :userid
  has_many :user_authority_category_settings
  has_many :template_copy_permissions
  has_many :template_version_favorites
  has_many :favorite_template_versions, through: :template_version_favorites, source: :template_version
  has_many :user_a_friendships, class_name: 'Friendship', foreign_key: 'user_a_id'
  has_many :friends_a, through: :user_a_friendships, source: :user_b
  has_many :user_b_friendships, class_name: 'Friendship', foreign_key: 'user_b_id'
  has_many :friends_b, through: :user_b_friendships, source: :user_a
  has_many :external_achievement_offers, foreign_key: 'author_user_id'
  has_many :difficulty_votes
  has_many :credibility_votes
  has_many :contact_messages, foreign_key: 'sender_id'
  has_many :comments
  has_many :suggested_awards, class_name: 'AwardSuggestion', foreign_key: 'suggested_user_id'
  has_many :authored_award_suggestions, class_name: 'AwardSuggestion', foreign_key: 'author_user_id'
  has_many :template_author_award_suggestions, class_name: 'AwardSuggestion', foreign_key: 'template_author_id'
  has_many :templates

  def friends
    (friends_a + friends_b).uniq
  end

  private

  def set_created
    self.created ||= Time.current if new_record?
  end
end
