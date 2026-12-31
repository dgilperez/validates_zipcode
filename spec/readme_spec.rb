# frozen_string_literal: true
require 'spec_helper'

describe 'README' do
  let(:readme) { File.read(File.expand_path('../README.md', __dir__)) }
  let(:patterns) { ValidatesZipcode::CldrRegexpCollection::ZIPCODES_REGEX.size }
  let(:without) { ValidatesZipcode::CldrRegexpCollection::COUNTRIES_WITHOUT_POSTCODES.size }

  it 'states the country counts of the pattern and no-postcode lists' do
    expect(readme).to include("**#{patterns + without} country codes**: #{patterns} with a postal code pattern")
    expect(readme).to include("and #{without} countries with no postal system")
    expect(readme).to include("The #{without} countries with no postal system")
  end

  it 'names every country whose postal code is optional' do
    optional = ValidatesZipcode::CldrRegexpCollection::ZIPCODES_REGEX.select { |_, regex| regex.match?('') }.keys.map(&:to_s)
    named = readme[/^(.+) have an optional postal code/, 1].scan(/\(([A-Z]{2})\)/).flatten

    expect(named).to match_array(optional)
  end
end
