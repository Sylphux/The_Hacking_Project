class ApplicationController < Sinatra::Base

    get '/' do
        erb :index, locals: {gossips: Gossip.all}
    end

    get '/gossips/new/' do
        erb :new_gossip #goes get index.erb in /views and puts it as content
    end

    post '/gossips/comment/' do
        Gossip.add_comment(params['index'], params['comment'])
        redirect '/'
    end

    get '/gossip/:id' do
        erb :show, locals: {n: params['id'], potin: Gossip.find(params['id'].to_i)}
    end

    get '/gossip/:id/edit' do
        erb :edit, locals: {n: params['id'], potin: Gossip.find(params['id'].to_i)}
    end

    post '/gossips/new/' do 
        puts "### Params : #{params}"
        Gossip.new(params["gossip_author"], params["gossip_content"]).save
        redirect '/'
    end

    post '/gossips/edit/' do 
        puts "### Edit Params : #{params}"
        Gossip.update(params["gossip_author"], params["gossip_content"], params["potin_index"])
        redirect '/'
    end

end