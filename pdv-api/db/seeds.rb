
User.find_or_create_by!(email: 'admin@pdv.com') do |user|
  user.name = 'Administrador'
  user.password = 'senha_segura_123'
  user.password_confirmation = 'senha_segura_123'
  user.role = :admin
end

puts "Admin criado com sucesso!"