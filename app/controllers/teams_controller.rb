class TeamsController < ApplicationController
  def index
    @teams = Team.all
  end

  def show
    @team = Team.find(params[:id])
    @players = @team.players.page(params[:page]).per(10)  # paginate on team show too
  end
end