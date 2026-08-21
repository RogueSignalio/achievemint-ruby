class UserTemplateView < ApplicationRecord
  self.table_name = 'user_template_view'
  belongs_to :user, foreign_key: :user_id
  belongs_to :template, foreign_key: :template_id
end
