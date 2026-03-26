puts "combien"
n1 = gets.chomp.to_i
n2 = 1

# version 1
# (1..n1.to_i).each { |i| puts i}

until n2 > n1 do
    puts n2
    n2 += 1
end