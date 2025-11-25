class QuestionsController < ApplicationController
  before_action :set_quiz

  def index
  end

  private

  def set_quiz
    @quiz = Quiz.find_by(id: params[:quiz_id])
  end
end