class Question < ApplicationRecord
  belongs_to :quiz

  enum :question_type, %i[text mcqs true_false]
end