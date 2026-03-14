require 'rails_helper'

RSpec.describe "participants/show", type: :view do
  before(:each) do
    assign(:participant, Participant.create!(
      name: "Name",
      department: "Department",
      email: "Email",
      notes: "Notes"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Department/)
    expect(rendered).to match(/Email/)
    expect(rendered).to match(/Notes/)
  end
end
