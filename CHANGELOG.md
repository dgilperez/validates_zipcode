# Changelog

All notable changes to this project will be documented in this file.

## Unreleased

## 0.9.1

- Accept `96939` (Ngerulmud) for Palau (PW), next to `96940` (Koror). Thanks to ~ @bardrop

## 0.9.0

**Heads up:** This release changes which postcodes pass for eight countries and territories that used to accept any value: Anguilla (AI), Saint Barthélemy (BL), DR Congo (CD), the Cayman Islands (KY), Saint Martin (MF), Montserrat (MS), Niue (NU) and Timor-Leste (TL). Malformed codes are now invalid for all eight, and blank values are now invalid for BL, KY and MF.

- Add patterns for eight countries and territories that accepted any value. Thanks to ~ @Ishaan3H
  - Cayman Islands (KY, `KY1-1100`), Saint Barthélemy (BL, `97133`) and Saint Martin (MF, `97150`)
  - Anguilla (AI, `AI-2640`), DR Congo (CD, `1004131`), Montserrat (MS, `MSR1110`), Niue (NU, `9974`) and Timor-Leste (TL, `TL10901`). The postcode is optional, so blank values stay valid

## 0.8.4

- Accept the current postcodes of four countries. The older forms stay valid. Thanks to ~ @Ishaan3H
  - Afghanistan (AF): 6 digits, such as `100208`
  - Ghana (GH): with dashes, such as `GT-372` and the digital address `GA-183-8164`
  - Palestine (PS): `P` and 7 digits, such as `P6100154`
  - Serbia (RS): 6 digits, such as `142515`

## 0.8.3

- Accept ZIP+4 codes, such as `00802-1222`, for American Samoa (AS), the Marshall Islands (MH), Palau (PW) and the US Virgin Islands (VI), like the US, PR, FM, GU and MP patterns already do. The formatter now handles these four like the US (`00802 1222` becomes `00802-1222`). Thanks to ~ @bardrop

## 0.8.2

- Fix the British Indian Ocean Territory (IO) postcode pattern: accept its UK-style postcode `BBND 1ZZ`, like the other British overseas territories (FK, GS, PN, SH, TC). The old pattern accepted any 5 digits and rejected `BBND 1ZZ`. The formatter now handles IO too (`bbnd1zz` becomes `BBND 1ZZ`). Thanks to ~ @bardrop
- Format Guernsey (GG), Isle of Man (IM) and Jersey (JE) postcodes like the UK ones: `je23ab` becomes `JE2 3AB`. They were validated but left as typed
- Fix an `IndexError` when validating a blank or 1-2 character postcode with `format: true` for GB, UK and the territories formatted like them. It is now reported as invalid

## 0.8.1

- Accept Kazakhstan's (KZ) 7-character postcode, such as `Z00Y5M3` (a letter, two digits, then letter, digit, letter, digit), alongside the 6-digit code. Thanks to ~ @bardrop

## 0.8.0

**Heads up:** This release changes which postcodes pass for some countries. The 50 countries without a postal system, such as Qatar (QA) and Côte d'Ivoire (CI), now accept any value, blank included; before, most of them required at least three letters or digits. Somalia (SO), Tonga (TO) and the US Minor Outlying Islands (UM) now accept blank or a well-formed code only, where they used to accept any three letters or digits.

- Document and consistently handle 50 countries with no postal codes, such as Qatar and Côte d'Ivoire. Thanks to ~ @johncurtislynch
- Update or add regexes for the following countries with optional postal codes: Somalia, Tonga, and the US Minor Outlying Islands. Thanks to ~ @johncurtislynch
- Standardize `nil` handling in postal code validator between countries with no regexes and countries with a regex that allows empty codes. This also fixes an issue where `ValidatesZipcode.valid?(96898, 'US')` would raise `TypeError`. Thanks to ~ @johncurtislynch
- Accept the current postcode formats of Iran (IR, 10 digits such as `11936-12345`), Taiwan (TW, 3+3 digits such as `106314`) and Vietnam (VN, 5 digits such as `70010`). Older forms stay valid. Thanks to ~ @bardrop

## 0.7.1

- Fix the United Kingdom (GB, UK) postcode pattern to anchor both alternatives. `\A` only applied to `GIR 0AA` and `\z` only to the regular form, so strings like `hello SW1A 2AA` or `GIR 0AA, London` were accepted — fixes #76. Thanks to ~ @bardrop

## 0.7.0

**Heads up:** This release requires Ruby >= 3.3 and ActiveModel >= 8.0, the versions that still receive security fixes. Apps on older Ruby or Rails should stay on 0.6.x (0.6.1 has the same postcode fixes).

- Drop support for end-of-life Ruby (< 3.3) and Rails (< 8.0); test on Ruby 3.3, 3.4 and 4.0 with Rails 8.0, 8.1 and main
- Replace the defunct Travis CI setup with GitHub Actions
- Accept Nigeria's (NG) 11-character digital postcode, such as `EK-01-A03-FK-01`, alongside the six-digit code. NIPOST launched it in October 2026. Thanks to ~ @Adeniyikayodee
- Fix the Moldova (MD) postcode pattern: accept the canonical `MD-####` form and bare 4-digit codes, and reject non-`MD` letter prefixes. The previous pattern required any two letters and rejected the hyphenated form — fixes #73

## 0.6.1

Backport of the postcode fixes in 0.7.0 for apps that cannot move to Ruby >= 3.3 and Rails >= 8.0 yet, released from the `0-6-stable` branch. Requirements are unchanged from 0.6.0.

- Accept Nigeria's (NG) 11-character digital postcode, such as `EK-01-A03-FK-01`, alongside the six-digit code. Thanks to ~ @Adeniyikayodee
- Fix the Moldova (MD) postcode pattern — fixes #73

## 0.6.0

**Heads up:** This release changes the behaviour of `ValidatesZipcode.valid?` when an unknown or malformed country code is passed. Previously, passing a country code not recognised by the gem (e.g. `'UKXXXXX'`) would return `true` — no regex to match against meant no failure. It will now return `false`.

If you were relying on the old behaviour (passing arbitrary country codes and expecting `true`), this is a breaking change for those cases. For everyone else, this is the expected fix — an unrecognised country is not a valid one.

- Return `false` when the country code is not a known ISO 3166-1 alpha-2 code, instead of silently returning `true` — fixes #67

## 0.5.3

- See commits up to 4e5a3132061d57d220d1616beb15d15a47d301df

## 0.5.2

- Added support for Puerto Rico, thanks to ~ @tahanson
- Added support for newer Honduras codes with backwards compatibility ~ @tahanson

## 0.5.1

- Fixes Mongolia postal codes, thanks to ~ @lucasfcunha

## 0.5.0

- Pass `format: true` option to the `validates_zipcode` or the constructor to attempt for format a given code using the (uncomplete) list of formatters by country. This process will happen before the validation takes place, dealing with case sensitive formats and whitespace, amongst others. This option is false by default for backwards compatibility. ~ @chloe-meister
- Fixed unconsistent behaviour by which the `ValidatesZipcode.format` and `ValidatesZipcode::Formatter.new(..).format` where formatting an invalid code, the former, and raising a validity error, the latter. ~ @chloe-meister

## 0.4.0

**HEADS UP**: While I don't think this update would break any system for anyone, many formats where revisited to make them more loose or strict, potentially rendering your data invalid, particularly in edge cases or with data that was already incorrect in the first place and not flagges as such. I recommend you check your data with the new version in case these validations are critical to you. I am not releasing this as a 1.0 because there are no breaking changes in the API though. See PR #54 for more details.

- Many regexps where modified to include recent changes in postal services, fix issues, narrow down formats that where unnecessary broad, allow for some looser cases such as optional whitespaces and making many of them case insensitive and removing countries with no postal codes - See PR #54. Thanks to ~ @ojsdude with some help from @dgilperez
- Allow the gem to generate test data from the formatters. See README ~ @ojsdude
- Officially support Ruby 3 and Rails 6.1

## 0.3.3

- Fixes AR regex

## 0.3.2

- Adds formatter for CA ~ @devthiago

## 0.3.1

- Removes forbidden combinations in the Netherlands ~ @gerard76

## 0.3.0

- Adds zipcode formatting feature ~ @aiomaster
- Drops support for EoL Rails < 4.2 and Ruby < 2.4. ~ @dgilperez

## 0.2.5

- Allows for a custom message passed to the validator ~ @andychongyz

## 0.2.4

- Fixes LV postal code format

## 0.2.3

- Fixes MU postal code format ~ @thrasherDGK

## 0.2.2

- Fixes LT postal code format ~ @tmeckhoff

## 0.2.1

- Fixes NI postal code format ~ Daniel Olivares

## 0.2.0

- Dropped support for Rails 3.2, 4.0, 4.1 and Ruby 1.9.3 and Ruby less than Ruby 2.3. This means those versions or combinations may still work for you, but they will not be tested nor receive support.
- Added support for Rails 6.0. Yeehaw!
- Support for Taiwan 5-digit codes, thanks to ~ @ThomasChiesa

## 0.1.1

- Relaxes UK / GB regex to support codes without whitespace. Fixes backward compatibility breaking in 0.0.20. ~ Thanks to @tom-lord

## 0.1.0

- Dropped support for Rails 4.0 and 4.1 and for older minor Ruby 2 versions. This means those versions or combinations will not be tested, they may still work but will not receive support. This change could potentially break some apps in the future. Also, gem is stable enough to merit a minor version. Hence, 0.1.0 is here.
- Added support for Rails 5.1 and 5.2 ~ @Onumis

## 0.0.20

- Merge UK and GB regex, using official regex provided by gob.uk. Breaks compatibility for codes without whitespace ~ @Onumis @dgilperez

## 0.0.19

- Fixes JP and IE formats, thanks to ~ @timokleemann

## 0.0.18

- Adds support for `excluded_country_codes` in the validation setup.
- Remove support for UAE, not reliable sources found, assume not used.

## 0.0.17

- Updates support for Luxembourg postal codes ~ @rivsc

## 0.0.16

- Support for old / new Israel postal codes ~ @EricLarch

## 0.0.15

- Support for old / new Lithuania postal codes ~ @EricLarch

## 0.0.14

- Support for Rails5 ~ @dgilperez

## 0.0.13

- Support for new Korea postal codes ~ @adlersantos

## 0.0.12

- Sweden whitespace made optional ~ @radubatori

## 0.0.11

- Fix Brazil zipcode ~ @pedrosfdcarneiro

## 0.0.10

- Support zip+6 for the USA ~ @dimroc

## 0.0.9

- Added Code of Conduct from Contributor Covenant ~ @dgilperez
- Fixed Regex for Greece thanks to @Masa331

## 0.0.8

- Added ValidatesZipcode.valid?(zipcode, country_alpha2) for usage outside models ~ @dgilperez
