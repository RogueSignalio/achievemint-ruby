class AuthItem < ApplicationRecord
  self.table_name = 'auth_item'
  self.inheritance_column = nil
  has_many :auth_item_children, class_name: 'AuthItemChild', foreign_key: 'parent'
  has_many :children, through: :auth_item_children, source: :auth_item
  has_one :auth_item_parent, class_name: 'AuthItemChild', foreign_key: 'child'
  has_one :parent, through: :auth_item_parent, source: :parent
end
