# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# db/seeds.rb
cursos = [
  { nome: "Sistemas de Informação", tipo_curso: :bacharelado },
  { nome: "Engenharia da Computação", tipo_curso: :bacharelado },
  { nome: "Engenharia Mecânica", tipo_curso: :bacharelado },
  { nome: "Engenharia Elétrica", tipo_curso: :bacharelado },
  { nome: "Engenharia de Controle e Automação", tipo_curso: :bacharelado },
  { nome: "Matemática", tipo_curso: :licenciatura },
  { nome: "Física", tipo_curso: :licenciatura },
  { nome: "Letras", tipo_curso: :licenciatura },
  { nome: "Geografia", tipo_curso: :licenciatura },
  { nome: "Design Gráfico", tipo_curso: :tecnologo }
]

cursos.each do |dados|
  Curso.find_or_create_by!(
    nome: dados[:nome],
    tipo_curso: dados[:tipo_curso]
  )
end

usuarios = [
  { email: "admin@email.com", password: "123456", password_confirmation: "123456", nome: "Admin", perfil: :admin, matricula: "111111111", telefone: "999999999" },
  { email: "aluno@email.com", password: "123456", password_confirmation: "123456", nome: "Aluno", perfil: :aluno, matricula: "222222222", telefone: "888888888" },
  { email: "monitor@email.com", password: "123456", password_confirmation: "123456", nome: "Monitor", perfil: :monitor, matricula: "333333333", telefone: "777777777" }
]

usuarios.each do |dados|
  Usuario.find_or_create_by!(email: dados[:email]) do |u|
    u.password = dados[:password]
    u.password_confirmation = dados[:password_confirmation]
    u.nome = dados[:nome]
    u.perfil = dados[:perfil]
    u.matricula = dados[:matricula]
    u.telefone = dados[:telefone]
  end
end

puts "Seeds concluídas com sucesso!"
puts "Total de cursos no banco: #{Curso.count}"
puts "Total de Usuarios no banco: #{Usuario.count}"
