# A kind of stupid bot tryuing to give flavors of ice creams
require 'http'
require 'json'
require 'dotenv'

Dotenv.load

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
    "prompt" => "cooking recipe steps",
    "max_tokens" => 100,
    "temperature" => 0.4,
    "model" => "babbage-002"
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
    puts "Voici 5 parfums de glace :"
    puts
    puts response_string
end