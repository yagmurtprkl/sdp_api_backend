class CreateSurveys < ActiveRecord::Migration[8.0]
  def change
    create_table :surveys do |t|
      t.string :title
      t.references :scale, null: false, foreign_key: true

      t.timestamps
    end
  end
end
