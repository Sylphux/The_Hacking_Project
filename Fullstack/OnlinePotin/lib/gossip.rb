class Gossip

    attr_accessor :author, :content, :all_gossips

    def initialize(author, content)
        @author = author
        @content = content
    end

    def self.add_comment(index, comment)
        index = index.to_i
        puts "### Add comm ! Index : #{index}"
        lines = File.readlines("./db/gossip.csv")
        lines[index - 1] = lines[index - 1] + "\"#{comment}\""
        File.open("./db/gossip.csv", "w") do |f|
            f.puts(lines)
        end
    end

    def self.update(author, content, index)
        puts "### #{author} #{content} #{index}"
        lines = File.readlines("./db/gossip.csv")
        lines[index.to_i - 1] = "\"#{author}\",\"#{content}\""
        File.open("./db/gossip.csv", "w") do |f|
            f.puts(lines)
        end
    end

    def self.find(n)
        csv = CSV.read("./db/gossip.csv")
        #"#{csv[n - 1][0]} says #{csv[n - 1][1]}" #le fichier csv est traité comme un array 2d
        potin_hash = {author: csv[n - 1][0], content: csv[n - 1][1]}
        return potin_hash
    end

    def save
        CSV.open("./db/gossip.csv", "ab") do |csv|
            csv << [@author, @content]
        end
    end

    def self.all
        all_gossips = []
        CSV.read("./db/gossip.csv").each do |csv_line|
            all_gossips << Gossip.new(csv_line[0], csv_line[1])
        end
        return all_gossips
    end

end