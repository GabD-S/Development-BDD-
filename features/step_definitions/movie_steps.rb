Given("I am on the RottenPotatoes home page") do
  visit movies_path
end

Given("the following movies exist:") do |movies_table|
  movies_table.hashes.each do |movie_attributes|
    Movie.create!(movie_attributes)
  end
end

When("I follow {string}") do |link|
  click_link link
end

When("I fill in {string} with {string}") do |field, value|
  fill_in field, with: value
end

When("I select {string} from {string}") do |value, field|
  select value, from: field
end

When("I press {string}") do |button|
  click_button button
end

Then("I should be on the RottenPotatoes home page") do
  assert_current_path(movies_path, ignore_query: true)
end

Then("I should be on the Create New Movie page") do
  assert_current_path(new_movie_path, ignore_query: true)
  assert_text("Create New Movie")
end

Then("I should see {string}") do |text|
  assert_text(text)
end

Then("I should see {string} before {string}") do |first_text, second_text|
  first_position = page.body.index(first_text)
  second_position = page.body.index(second_text)

  assert(first_position, "Expected to find #{first_text.inspect} on the page")
  assert(second_position, "Expected to find #{second_text.inspect} on the page")
  assert_operator(first_position, :<, second_position)
end
