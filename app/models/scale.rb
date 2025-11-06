class Scale < ApplicationRecord
  has_many :surveys, dependent: :destroy
end
