#repeter

puts "salut, combien de reps ?"
print "Nombre de reps : "
reps = gets.chomp.to_i #remplit la variable d'un string écrit et la convertit en integer

#il faut forcément convertir le string reps en integer à un moment sinon ça bug

reps.times do
  puts "Salut, ça farte ?"
end