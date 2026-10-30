# Achieve Mint

This is the Achive Mint API client built in Ruby

## Installation

Installing the gem from this repository:

`gem build achievemint.gemspec`

`gem install ./achievemint_0.1.0.gem`


Add this line to your application's Gemfile:

```ruby
gem 'achievemint'
```

And then execute:

    $ bundle install

Or install it yourself as:

    $ gem install achievemint

## Usage


```
require 'achievemint'

client = Achievemint::V1::Client.new({app_id}, {app_secret})

client.get_user(100)
```


To use this client, you have to have an Achieve Mint account and create an API App via the user dashboard.


full example:

```
require 'achievemint'

app_id = 'your_app_id'
app_secret = 'your_app_secret'

client = Achievemint::v1::Client.new(app_id, app_secret)

client.get_user(100)
```


To set up a new Achieve Mint client:

` client = Achievmint::V1::Client.new(app_id, app_secret) `

The current list of API methods available are:

- create_user
  - Requires a name and email attribute: `client.create_user('User Name', 'user@email.com')`

- award_achievement
  - Requires an achievement id and user email or id `client.award_achievement(15,33)` OR `client.award_achievement(15, 'user@email.com')`

- get_category_template_versions
  - Requires the category id or category name: `client.get_category_template_versions(10)` OR `client.get_category_template_versions('Art')`

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and tags, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/achievemint.

