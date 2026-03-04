class MatchesController < ApplicationController
  before_action :set_match, only: [:show, :edit, :update, :destroy]

  def index
    @matches = Match.all
  end

  def show
  end

  def new
    @match = Match.new
  end

  def create
    @match = Match.new(match_params)
    if @match.save
      redirect_to @match, notice: "Partido creado correctamente."
    else
      render :new
    end
  end

  def edit
    # @match se carga en set_match
  end

  def update
    if @match.update(match_params)
      redirect_to @match, notice: "Partido actualizado correctamente."
    else
      render :edit
    end
  end

  def destroy
    @match.destroy
    redirect_to matches_path, notice: "Partido eliminado correctamente."
  end

  private

  def set_match
    @match = Match.find(params[:id])
  end

  def match_params
    params.require(:match).permit(:team_home_id, :team_away_id, :date, :score_home, :score_away)
  end
end