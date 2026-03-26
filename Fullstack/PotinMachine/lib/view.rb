class View

    def self.greet
        puts "\n---------------------------------------------"
        puts "       Welcome to the potin machine.".colorize(32)
        puts "c : create | x : delete | r : read | x : exit"
        puts "---------------------------------------------"
    end

    def self.show_potins(potins)
        i = 1
        for n in potins
            puts "\n#{i.to_s} | #{n.user} says '#{n.content}'"
            i += 1
        end
    end

    def delete_potin
        print "Potin number : ".colorize(34)
        return gets.chomp.to_s
    end

    def create_potin
        print "Potin author : ".colorize(34)
        user = gets.chomp.to_s
        print "Potin : ".colorize(34)
        content = gets.chomp.to_s
        return { thepotin: content, author: user }
    end

end