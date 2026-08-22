class AuthItemChild < ApplicationRecord
  self.table_name = 'auth_item_child'
  belongs_to :parent, class_name: 'AuthItem', foreign_key: 'parent'
  belongs_to :auth_item, class_name: 'AuthItem', foreign_key: 'child'
end
