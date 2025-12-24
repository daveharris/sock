class Answer < ApplicationRecord
  ANSWER_COUNT = 10

  normalizes :name, with: -> { it.to_s.downcase.strip }

  validates :name, presence: true, uniqueness: true
end
