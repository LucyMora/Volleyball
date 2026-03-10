class TeamsController < ApplicationController

  def index
    @teams = Team.all
  end

  def show
    @team = Team.find(params[:id])

    @matches = Match.where(
      "team_home_id = ? OR team_away_id = ?",
      @team.id,
      @team.id
    )
  end

end