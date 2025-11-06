class Survey < ApplicationRecord
  belongs_to :scale
  has_many :responses, dependent: :destroy
end
