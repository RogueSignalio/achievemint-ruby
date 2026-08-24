class AwardSuggestion < ApplicationRecord
  self.table_name = 'award_suggestion'
  belongs_to :conversation
  belongs_to :message
  belongs_to :template_version
  belongs_to :author, class_name: 'User', foreign_key: 'author_user_id'
  belongs_to :suggested_user, class_name: 'User', foreign_key: 'suggested_user_id'
  belongs_to :template_author, class_name: 'User', foreign_key: 'template_author_id'
end
