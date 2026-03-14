require 'rails_helper'

RSpec.describe "participants/index", type: :view do
  before(:each) do
    assign(:participants, [
      Participant.create!(
        name: "Name",
        department: "Department",
        email: "Email",
        notes: "Notes"
      ),
      Participant.create!(
        name: "Name",
        department: "Department",
        email: "Email",
        notes: "Notes"
      )
    ])
  end

  it "renders a list of participants" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Department".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Email".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Notes".to_s), count: 2
  end
end
