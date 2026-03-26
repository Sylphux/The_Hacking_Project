#A nice bot able to hold real conversations without using too many tokens

require 'http'
require 'json'
require 'dotenv'
Dotenv.load

def converse_with_ai(input_for_ai, imported_conv_hist)
    # puts ENV['OPENAI_API']

    #assignation de la clé et url utilisée
    api_key = ENV['OPENAI_API']
    url = "https://api.openai.com/v1/completions"

    #demande d'autorisation de l'app en json à openai
    headers = {
        "Content-Type" => "application/json",
        "Authorization" => "Bearer #{api_key}"
    }

    #envoi de data à l'api en json
    data = {
    "prompt" => imported_conv_hist + input_for_ai,
    "max_tokens" => 150,
    "n" => 1,
    "temperature" => 0.0,
    "model" => "gpt-3.5-turbo-instruct"
    }

    # récupération de la réponse
    response = HTTP.post(url, headers: headers, body: data.to_json)
    response_body = JSON.parse(response.body.to_s)

    # vérifie si il y a une réponse ou une erreur
    if !response_body.include?('choices')
        puts response_body.inspect
    else
        response_string = response_body['choices'][0]['text']
        #affiche la réponse
        return response_string
    end
end

inputman = ""
conv_hist = ""

while 2 > 1 do 

    print "You: "
    inputman = gets.chomp
    break if inputman.downcase == "stop"
    lastmessage = converse_with_ai(inputman, conv_hist)
    puts "Stupidbot200: #{lastmessage}"
    conv_hist = conv_hist + lastmessage

end

puts "Chat is over, goodbye"