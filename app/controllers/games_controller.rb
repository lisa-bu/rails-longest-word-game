require "json"
require "open-uri"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ('A'..'Z').to_a.sample }
  end

  def score
    @word = params[:word].upcase
    @letters = params[:letters].split(" ")
    url = "https://dictionary.lewagon.com/#{@word}"
    response = URI.parse(url).read
    data = JSON.parse(response)
    if data["found"]
      word_count= @word.chars.tally
      letters_count= @letters.tally
      word_count.all? do |char, count|
        if letters_count[char] >= count
          @result =  "Congratulations #{@word} is a valid English word!"
        else
          @result = "Sorry but #{@word} cannot be built out of #{@letters}"
        end
      end
    else
      @result = "Sorry but #{@word} is not a valid English word"
    end
  end
end
