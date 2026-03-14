require 'rails_helper'

RSpec.describe "participants/edit", type: :view do
  let(:participant) {
    Participant.create!(
      name: "MyString",
      department: "MyString",
      email: "MyString",
      notes: "MyString"
    )
  }

  before(:each) do
    assign(:participant, participant)
  end

  it "renders the edit participant form" do
    render

    assert_select "form[action=?][method=?]", participant_path(participant), "post" do

      assert_select "input[name=?]", "participant[name]"

      assert_select "input[name=?]", "participant[department]"

      assert_select "input[name=?]", "participant[email]"

      assert_select "input[name=?]", "participant[notes]"
    end
  end
end
