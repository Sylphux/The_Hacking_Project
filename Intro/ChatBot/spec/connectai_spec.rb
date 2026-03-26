require_relative '../lib/connectai'

describe "the login open ai method" do 
    it "should return response, and response is not nil" do
        expect(login_openai_test).not_to be_nil
    end
end