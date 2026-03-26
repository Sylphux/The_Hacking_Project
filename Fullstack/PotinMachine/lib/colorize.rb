class String
    # Create a method to colorize text
    def colorize(color_code)
        "\e[#{color_code}m#{self}\e[0m"
    end
end