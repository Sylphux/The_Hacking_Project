class Controller 

    def initialize
        @view = View.new
    end

    def create_potin
        params = @view.create_potin #contains {potin, user}
        potin = Potin.new(params[:author], params[:thepotin])
        potin.save
        puts "Potin created.".colorize(32)
    end

    def delete_potin
        line_to_delete = @view.delete_potin.to_i
        Potin.delete_potin(line_to_delete)
        puts "Potin deleted".colorize(32)
    end

    def read_potins
        View.show_potins(Potin.all)
    end

end