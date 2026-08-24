class TemplateVersion < ApplicationRecord
  self.table_name = 'template_version'
  has_many :achievements
  has_many :achievement_requests
  belongs_to :template
  has_many :template_version_categories
  has_many :categories, through: :template_version_categories
  has_many :template_version_favorites
  has_many :favorited_users, through: :template_version_favorites, source: :user
  has_many :template_version_prerequisites
  has_many :template_version_uploads
  has_many :uploads, through: :template_version_uploads, source: :upload
  has_many :point_values
  has_many :external_achievement_offers
  has_many :award_suggestions
end
