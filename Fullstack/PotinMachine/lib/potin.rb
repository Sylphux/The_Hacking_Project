class Potin

    attr_accessor :user, :content, :potins

    def initialize(user, content)
        @content = content
        @user = user
    end

    def save
        if !(File.exist?("db/potins.csv")) || File.size("db/potins.csv").to_i < 4 # Creates file with columns 1 and 2 if doesnt exist or doesnt have cols
            File.write("db/potins.csv", "1,2\n", mode: "w")
        end
        File.write("db/potins.csv", "#{@user},#{@content}\n", mode: "a")
        puts "DB Size : #{File.size("db/potins.csv").to_i}"
    end

    def self.delete_potin(line_to_delete)
        newpot = []
        l = 0
        File.readlines('db/potins.csv', chomp: true).each do |line| # stores all lines except selected in newpot
            unless l == line_to_delete or l == 0
                newpot << line
            end
            l += 1
        end
        File.write("db/potins.csv", "1,2\n", mode: "w")
        for n in newpot
            File.write("db/potins.csv", "#{n}\n", mode: "a")
        end
    end

    def self.all #reads potins.csv, created an object for each potin
        @potins = [] # empty array
        File.readlines('db/potins.csv', chomp: true).each do |line|
            if line.partition(',')[0] != '1'
                @potins << (Potin.new(line.partition(',')[0], line.partition(',')[2]))
            end
        end
        return @potins
    end

end