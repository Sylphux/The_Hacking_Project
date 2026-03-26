puts "combien d'email générer"
print "combien ???? : "
n1 = gets.chomp.to_i
n2 = 1

arr = Array.new

n1.times do
    arr.push("jean.dupont#{n2}@gmail.com")
    puts "added email #{arr.last}"
    n2 +=1
end

puts "complete"

# puts arr