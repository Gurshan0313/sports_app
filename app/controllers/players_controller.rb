class PlayersController < ApplicationController
  def index
    @players = Player.includes(:team, :position)  # eager load to avoid N+1
    # Simple search
    if params[:search].present?
      @players = @players.where("name ILIKE ?", "%#{params[:search]}%")
    end
    # Hierarchical search (filter by team)
    if params[:team_id].present?
      @players = @players.where(team_id: params[:team_id])
    end
    # Pagination
    @players = @players.page(params[:page]).per(10)
  end

  def show
    @player = Player.find(params[:id])
  end
end