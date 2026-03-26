#que les email pairs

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

puts "generation complete"

puts "only even emails in the list"

sel = 1

until sel == n1 || sel == n1 + 1
    puts arr[sel]
    sel += 2
end

# puts arr