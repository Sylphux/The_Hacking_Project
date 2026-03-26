#piramiode 1 gauche

puts "Quelle taille pour ta pyramide ?"
print "Alors broski : "
n1 = gets.chomp.to_i

while n1 > 25
    puts "Trop grande. C'est 25 max ici."
    print "Alors broski : "
    n1 = gets.chomp.to_i
end

n2 = 1

while n2 <= n1 do
    n2.times do
        print "#"
    end
    puts "\n"
    n2 += 1
end