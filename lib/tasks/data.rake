require 'csv'

namespace :data do
  task :matches => :environment do

    puts "Limpiando base de datos..."

    Match.destroy_all
    Team.destroy_all

    puts "Creando datos..."

    CSV.foreach("data/matches.csv", headers: true) do |row|

      home_team = Team.find_or_create_by(name: row["home_team"])
      away_team = Team.find_or_create_by(name: row["away_team"])

      Match.create(
        team_home: home_team,
        team_away: away_team,
        date: row["date"],
        score_home: row["score_home"],
        score_away: row["score_away"]
      )

    end

    puts "Datos creados correctamente"

  end
end