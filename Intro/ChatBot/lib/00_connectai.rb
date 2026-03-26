#tries to establish a connection to the AI
def login_openai_test
    require 'http'
    require 'dotenv'
    Dotenv.load

    api_key = ENV["OPENAI_API"]
    url = "https://api.openai.com/v1/models"
    headers = {
    "Content-Type" => "application/json",
    "Authorization" => "Bearer #{api_key}"
    }

    response = HTTP.get(url, headers: headers)
    return response
end