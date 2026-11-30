class CreateCursos < ActiveRecord::Migration[8.1]
  def change
    create_table :cursos do |t|
      t.string :nome
      t.integer :tipo_curso, null: false, default: 0

      t.timestamps
    end

    add_index :cursos, [ :nome, :tipo_curso ], unique: true
  end
end
