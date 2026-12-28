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
end
