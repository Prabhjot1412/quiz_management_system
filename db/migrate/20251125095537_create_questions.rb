class CreateQuestions < ActiveRecord::Migration[8.0]
  def change
    create_table :questions do |t|
      t.references :quiz
      t.integer :question_type
      t.text :question_text
      t.text :answer
      t.json :choices
      t.boolean :answer_bool

      t.timestamps
    end
  end
end
