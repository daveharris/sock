class CreateAnswers < ActiveRecord::Migration[8.0]
  def change
    create_table :answers do |t|
      t.string :name
      t.json :answers

      t.timestamps
    end
  end
end
