puts "Ton age ?"
n1 = gets.chomp.to_i
n2 = 0

n1.times do

    if n2 == n1 || n2 == n1 + 1
        puts "il y a #{n1} ans, tu avais la moitié de ton age actuel !"
    else
        puts "il y a #{n1} ans, tu avais #{n2} ans !"
    end
    n2 += 1
    n1 -= 1
    
end