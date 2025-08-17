require 'rails_helper'

RSpec.describe User, type: :model do
  it "has many posts" do
    user = build(:user)
    expect(user).to respond_to(:posts)
  end
end