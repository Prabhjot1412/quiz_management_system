# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

quiz = Quiz.find_or_create_by(name: 'Harry Potter Trivia')
quiz.questions.create!(
  question_type: 0,
  question_text: "what is the name of the Main protagonist",
  answer: "harry potter"
)

quiz.questions.create!(
  question_type: 1,
  question_text: "what is the name of the main Antagonist",
  choices: [ "voldemort", "Ron Weasealy", "all", "none"]
)

quiz.questions.create!(
  question_type: 2,
  question_text: "Is Harry in Griffindor",
  answer: true
)
