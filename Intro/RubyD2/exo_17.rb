#piramide 3 center

puts "Quelle taille pour ta pyramide ?"
print "Alors broski : "
n1 = gets.chomp.to_i

while n1 > 25
    puts "Trop grande. C'est 25 max ici."
    print "Alors broski : "
    n1 = gets.chomp.to_i
end

n2 = 1

blocnumber = -1
sidenumber = n1 - 1

n1.times do

    blocnumber += 2

    sidenumber.times do
        print " "
    end

    blocnumber.times do
        print "#"
    end

    sidenumber.times do
        print " "
    end

    puts "\n"

    sidenumber -= 1

end