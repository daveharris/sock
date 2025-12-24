class AnswersController < ApplicationController
  def index
    @answers = Answer.order(created_at: :desc)
  end

  def new
    @answer = Answer.new
  end

  def create
    @answer = Answer.new(answer_params)

    if @answer.save
      redirect_to root_path, notice: "Answer submitted<br/><br/> Good luck!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def answer_params
    params.require(:answer).permit(:name, answers: [])
  end
end
