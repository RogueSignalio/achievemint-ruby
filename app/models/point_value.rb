class PointValue < ApplicationRecord
  self.table_name = 'point_value'
  belongs_to :template_version
end
