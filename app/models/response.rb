class Response < ApplicationRecord
  belongs_to :participant
  belongs_to :survey
end
