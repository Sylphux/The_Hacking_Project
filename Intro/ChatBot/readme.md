# Chatbot day
### with The Hacking Project

Today, we learned how to connect to the openai api and use it to make a nice chatbot in ruby

We first tested the connection with 00_connectai.rb

then made our first chatbot returning 5 random flavors of ice cream in 00_app.rb

we tried to do the same with 01_recette.rb but for a random recipe and more tokens.

Then we switched models and started using "gpt-3.5-turbo-instruct" on 02_realbot.rb to have a more coherent conversation

for this better bot, we also implemented a conversation history feature, that makes the bot able to keep track of the conversation.
For that, we just sent the integrity of the conversation + the new prompt using a variable

The last exercice was to correct a broken labyrinth generating program with the help of ai, but i didnt need ai for this.
using AI is very power consumming and if there is something ai can do I can also do with my brain, I will do it.