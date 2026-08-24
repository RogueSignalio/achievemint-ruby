class CategoryPopularity < ApplicationRecord
  self.table_name = 'category_popularity'
  belongs_to :category
end
