class Question < ApplicationRecord
  belongs_to :quiz

  # questions are rendenred with partials named after each of these types.
  # when adding more question_type also add respective partial in views/questions/
  enum :question_type, %i[text mcqs true_false]
end