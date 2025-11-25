class QuizController < ApplicationController
  skip_before_action :verify_authenticity_token , only: [:calculate]

  def index
  end

  def create
    @quiz = Quiz.new(name: params[:name])
    if @quiz.save
      redirect_to '/admin'
    else
      render json: { error: 'Failed to create quiz' }, status: :unprocessable_entity
    end
  end

  def destroy
    @quiz = Quiz.find_by(id: params[:id])
    @quiz.destroy if @quiz
    redirect_to '/admin'
  end

  def calculate
    answers = params[:answers]
    quiz = Quiz.find_by(id: params[:quiz_id])
    correct_count = 0

    quiz.questions.each_with_index do | question, index |
      case question.question_type
      when 'text'
        correct_count += 1 if question.answer.strip.downcase == answers[index]['value'].strip.downcase
      when 'mcqs'
        correct_choices = question.choices.select { |k, v| v }.keys
        user_choices = answers[index]['value'].is_a?(Array) ? answers[index]['value'].map(&:strip) : [answers[index]['value'].strip]
        correct_count += 1 if correct_choices.sort == user_choices.sort
      when 'true_false'
        correct_count += 1 if (question.answer_bool && answers[index]['value'] == 'true') || (!question.answer_bool && answers[index]['value'] == 'false')
      end
    end

    render json: { correct_answers: correct_count, total_questions: quiz.questions.count, score: "#{correct_count}/#{quiz.questions.count}" }
  end
end
