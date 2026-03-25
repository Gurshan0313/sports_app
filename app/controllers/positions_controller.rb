class PositionsController < ApplicationController
  def index
    @positions = Position.all
  end

  def show
    @position = Position.find(params[:id])
    @players = @position.players.page(params[:page]).per(10)
  end
end