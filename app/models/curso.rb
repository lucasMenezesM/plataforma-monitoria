class Curso < ApplicationRecord
  enum :tipo_curso, {
    bacharelado: 0,
    licenciatura: 1,
    tecnologo: 2
  }, default: :bacharelado

  validates :nome, presence: true, uniqueness: { scope: :tipo_curso, case_sensitive: false }
  validates :tipo_curso, presence: true
end
