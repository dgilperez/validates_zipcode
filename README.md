# ValidatesZipcode [![CI](https://github.com/dgilperez/validates_zipcode/actions/workflows/ci.yml/badge.svg)](https://github.com/dgilperez/validates_zipcode/actions/workflows/ci.yml) [![Gem Version](https://badge.fury.io/rb/validates_zipcode.svg)](https://badge.fury.io/rb/validates_zipcode)

Adds zipcode / postal code validation support to Rails (ActiveModel), considering postal code formats for mostly every country.

``ValidatesZipcode`` supports **250 country codes**: 200 with a postal code pattern in [lib/validates_zipcode/cldr_regex_collection.rb](lib/validates_zipcode/cldr_regex_collection.rb), and 50 countries with no postal system, listed in [lib/validates_zipcode/countries_without_postcodes.rb](lib/validates_zipcode/countries_without_postcodes.rb). The patterns started from the [CLDR](http://unicode.org/cldr/trac/browser/tags/release-27-d05/common/supplemental/postalCodeData.xml) postal code data (release 27, around 159 countries) and have been updated since. See [CHANGELOG.md](CHANGELOG.md) for the changes in each release.

**Countries without postal codes.** The 50 countries with no postal system, such as Qatar (QA) and Côte d'Ivoire (CI), accept any value, blank and `nil` included.

Anguilla (AI), DR Congo (CD), Jamaica (JM), Lebanon (LB), Montserrat (MS), Niue (NU), Somalia (SO), Timor-Leste (TL), Tonga (TO) and the US Minor Outlying Islands (UM) have an optional postal code: they accept blank, `nil`, or a well-formed code, and reject anything else.

**Unknown or malformed country codes.** A country code of two ASCII letters that is in neither list, such as `ZZ`, still validates without errors. A country code that is not exactly two ASCII letters, such as `UKXXXXX`, `USA`, `U`, `12` or an empty string, returns `false` (since 0.6.0).

**Recent changes.** Since 0.6.0: a malformed country code returns `false` instead of `true` (0.6.0); Nigeria (NG) accepts its 11-character digital postcode and Moldova (MD) the `MD-####` form (0.7.0); the GB/UK pattern is anchored at both ends, so `hello SW1A 2AA` no longer passes (0.7.1); the 50 countries without postal codes and the optional codes of SO, TO and UM behave as described above, and Iran (IR, 10 digits), Taiwan (TW, 3+3 digits) and Vietnam (VN, 5 digits) accept their current formats while older forms stay valid (0.8.0); Kazakhstan (KZ) accepts its 7-character postcode, such as `Z00Y5M3`, alongside the 6-digit code (0.8.1); the British Indian Ocean Territory (IO) accepts `BBND 1ZZ` instead of any 5 digits (0.8.2); American Samoa (AS), the Marshall Islands (MH), Palau (PW) and the US Virgin Islands (VI) accept ZIP+4 codes, such as `00802-1222` (0.8.3); Afghanistan (AF, 6 digits), Ghana (GH, `GT-372` and `GA-183-8164`), Palestine (PS, `P` and 7 digits) and Serbia (RS, 6 digits) accept their current formats while older forms stay valid (0.8.4); Anguilla (AI), Saint Barthélemy (BL), DR Congo (CD), the Cayman Islands (KY), Saint Martin (MF), Montserrat (MS), Niue (NU) and Timor-Leste (TL) have a pattern instead of accepting any value, and BL, KY and MF reject blanks (0.9.0); Palau (PW) accepts `96939` alongside `96940` (0.9.1).

``ValidatesZipcode`` supports the Ruby and Rails versions that still receive security fixes: Ruby >= 3.3 and Rails (ActiveModel) >= 8.0. For older versions, use the v0.6 series (Rails >= 4.2, Ruby >= 2.4) or the v0.2 series (Rails 3.2, Ruby 1.9.3).

## Installation

Add this line to your application's Gemfile:
```ruby
gem 'validates_zipcode'
```

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install validates_zipcode

## Usage

### With ActiveModel::Validations

```ruby
validates_zipcode :zipcode

validates :zipcode, zipcode: true
```

``ValidatesZipcode`` expects the model to have an attribute called ``country_alpha2`` to contain the country code.
You can provide your own country_code using ``:country_code`` option, or specify which attribute contains this information
using ``:country_code_attribute`` option.

```ruby
validates :zipcode, zipcode: { country_code: :es }

validates :zipcode, zipcode: { country_code_attribute: :my_country_code_column }
```

#### Error Messaging

If you need to localize the error message, just add this to your I18n locale file:

```yaml
errors:
  messages:
    invalid_zipcode: Your zipcode error message.
```

You can override this on a per-model basis by passing in a ``:message`` key with the validation:

```ruby
validates :zipcode, zipcode: { message: 'Your per-model zipcode error message.' }
```

### Without ActiveModel::Validations

```ruby
ValidatesZipcode.valid?('93108', 'ES')
# => true
```

### Formatting

This gem can also be used for formatting zipcodes according to country specific rules.

```ruby
ValidatesZipcode.format('Sw1A 2aA', 'UK')
# => 'SW1A 2AA'
```

If the zipcode is not valid an exception is raised.

```ruby
ValidatesZipcode.format('Sw1A 2aA', 'FR')
# => raises ValidatesZipcode::InvalidZipcodeError
```

At the moment not every country is supported. See [lib/validates_zipcode/formatter.rb](lib/validates_zipcode/formatter.rb) to find all available countries.

### Test data

In order to generate test data, we suggest using the [regexp-examples gem](https://github.com/tom-lord/regexp-examples)
This dependency will allow you to create examples as follows:

```ruby
require "regexp-examples"

ValidatesZipcode::CldrRegexpCollection::ZIPCODES_REGEX[:ES].examples

# => ["00000", "00001", "00002", "00003", ..., "44443", "44444"]

ValidatesZipcode::CldrRegexpCollection::ZIPCODES_REGEX[:ES].random_example

# => "27072"
```

## Contributing

1. Fork it
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request

Also, you should read and follow our [Code of Conduct](https://github.com/dgilperez/validates_zipcode/blob/master/CODE_OF_CONDUCT.md).

## Contributors

To see the generous people who have contributed code, take a look at the [contributors list](http://github.com/dgilperez/validates_zipcode/contributors).

## Maintainers

* [David Gil](http://github.com/dgilperez)

## License

Copyright (c) 2014 David Gil Pérez, released under the MIT license
