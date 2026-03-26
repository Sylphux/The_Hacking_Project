puts "Ton age ?"
n1 = gets.chomp.to_i
n2 = 0

n1.times do
    puts "il y a #{n1} ans, tu avais #{n2} ans !"
    n2 += 1
    n1 -= 1
end
