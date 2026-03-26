puts "Ton année de naissance ?"
n1 = gets.chomp.to_i

n2 = 2025
n3 = 0

until n1 > n2 do
    puts "#{n1} et ton age à cette année : #{n3}"
    n1 += 1
    n3 += 1
end