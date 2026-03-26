require 'bundler'
Bundler.require


$:.unshift File.expand_path("./../lib", __FILE__)

require 'controller'
require 'gossip'


def perform 

    puts Gossip.all

end

perform