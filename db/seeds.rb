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

question1 = quiz.questions.find_by(question_text: "what is the name of the Main protagonist")
if question1.blank?
  quiz.questions.create!(
    question_type: 0,
    question_text: "what is the name of the Main protagonist",
    answer: "harry potter"
  )
end

question2 = quiz.questions.find_by(question_text: "what is the name of the main Antagonist")
if question2.blank?
  quiz.questions.create!(
    question_type: 1,
    question_text: "what is the name of the main Antagonist",
    choices: { "voldemort": true, "Ron Weasealy": false, "all": false, "none": false }
  )
end

question3 = quiz.questions.find_by(question_text: "Is Harry in Griffindor")
if question3.blank?
  quiz.questions.create!(
    question_type: 2,
    question_text: "Is Harry in Griffindor",
    answer_bool: true
  )
end

quiz3 = Quiz.find_or_create_by(name: 'Shin chan Trivia')

question1 = quiz.questions.find_by(question_text: "what is the name of the Main protagonist")
if question1.blank?
  quiz.questions.create!(
    question_type: 0,
    question_text: "what is the name of the Main protagonist",
    answer: "Shin chan"
  )
end

question2 = quiz.questions.find_by(question_text: "what is the name of the main Antagonist")
if question2.blank?
  quiz.questions.create!(
    question_type: 1,
    question_text: "what is the name of shin chan's dog",
    choices: { "kuro": false, "Shiro": true, "all": false, "none": false }
  )
end

question3 = quiz.questions.find_by(question_text: "Does Shin chan have a younger sister")
if question3.blank?
  quiz.questions.create!(
    question_type: 2,
    question_text: "Does Gwen have Omnitrix powers",
    answer_bool: true
  )
end

quiz2 = Quiz.find_or_create_by(name: 'Ben Ten Trivia')

question1 = quiz.questions.find_by(question_text: "what is the name of the Main protagonist")
if question1.blank?
  quiz.questions.create!(
    question_type: 0,
    question_text: "what is the name of the Main protagonist",
    answer: "ben tennyson"
  )
end

question2 = quiz.questions.find_by(question_text: "what is the name of the main Antagonist")
if question2.blank?
  quiz.questions.create!(
    question_type: 1,
    question_text: "what is the name of the main Antagonist",
    choices: { "Vilgax": true, "Gwen": false, "all": false, "none": false }
  )
end

question3 = quiz.questions.find_by(question_text: "Does Gwen have Omnitrix powers")
if question3.blank?
  quiz.questions.create!(
    question_type: 2,
    question_text: "Does Gwen have Omnitrix powers",
    answer_bool: false
  )
end

admin = User.create(email: "admin@admin.test", password: '123456', user_role: 'admin')
puts admin
puts "Seeds generated Successfully"