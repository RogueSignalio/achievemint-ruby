class ContactMessage < ApplicationRecord
  self.table_name = 'contact_message'
  belongs_to :user
end
