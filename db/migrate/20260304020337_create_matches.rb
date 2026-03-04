class CreateMatches < ActiveRecord::Migration[8.0]
  def change
    create_table :matches do |t|
      t.integer :team_home_id
      t.integer :team_away_id
      t.date :date
      t.integer :score_home
      t.integer :score_away

      t.timestamps
    end

    add_foreign_key :matches, :teams, column: :team_home_id
    add_foreign_key :matches, :teams, column: :team_away_id
  end
end