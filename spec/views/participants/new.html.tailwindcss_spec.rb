require 'rails_helper'

RSpec.describe "participants/new", type: :view do
  before(:each) do
    assign(:participant, Participant.new(
      name: "MyString",
      department: "MyString",
      email: "MyString",
      notes: "MyString"
    ))
  end

  it "renders new participant form" do
    render

    assert_select "form[action=?][method=?]", participants_path, "post" do

      assert_select "input[name=?]", "participant[name]"

      assert_select "input[name=?]", "participant[department]"

      assert_select "input[name=?]", "participant[email]"

      assert_select "input[name=?]", "participant[notes]"
    end
  end
end
