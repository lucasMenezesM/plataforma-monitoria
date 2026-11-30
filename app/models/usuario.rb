class Usuario < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  normalizes :nome, with: ->(valor) { valor.strip.squish }
  normalizes :telefone, with: ->(valor) { valor.gsub(/\D/, "") }
  normalizes :matricula, with: ->(valor) { valor.strip }

  enum :perfil, { aluno: 0, monitor: 1, admin: 2 }, default: :aluno

  validates :nome, presence: true
  validates :matricula, uniqueness: { case_sensitive: false }, allow_blank: true
  validates :perfil, presence: true
end
