class UserAuthTask < ApplicationRecord
  self.table_name = 'user_auth_task'
  self.inheritance_column = nil
  belongs_to :user, foreign_key: :user_id

  #self.ignored_columns = %w(hash)
  class << self
    def instance_method_already_implemented?(method_name)
      return true if method_name == "hash"
      super
    end
  end

  def hash_value
    self[:hash]
  end

  def hash_value=(value)
    self[:hash] = value
  end
end
