class Router

    def initialize
        @controller = Controller.new
    end

    def perform
        View.greet
        while true # Gets the program to run indefinitely
            puts "\nDo what ? (c/r/d/x)".colorize(34)
            ask = gets.chomp.to_s
            case ask # Scans for entry
            when "x"
                puts "Quitting..."
                exit
            when "c"
                puts "Creating potin..."
                @controller.create_potin
            when "d"
                puts "Deleting potin..."
                @controller.delete_potin
            when "r"
                puts "Reading potins..."
                @controller.read_potins
            else
                puts "Bad input."
            end
        end
    end

end