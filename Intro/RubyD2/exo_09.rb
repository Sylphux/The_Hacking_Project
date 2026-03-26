puts "Ton année de naissance ?"
n1 = gets.chomp.to_i

n2 = 2025

until n1 > n2 do
    puts n1
    n1 += 1
end
