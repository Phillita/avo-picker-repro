# Searchable belongs_to picker opens again after a pick

This app reproduces a bug in the searchable `belongs_to` picker from `avo-advanced_search`.

## Versions

- avo 4.4.3
- avo-advanced_search 4.4.0
- Rails 8.1.4.1
- Ruby 3.4.8

## Setup

1. Set the gem server token: `bundle config set --global https://packager.dev/avo-hq/ <token>`.
2. Install the gems: `bundle install`.
3. Create the database and the users: `bin/rails db:prepare db:seed`.
4. Start the server with a license key: `AVO_LICENSE_KEY=<key> bin/rails server`.

## Steps

1. Open http://localhost:3000. The app opens the "New Post" form.
2. Click the "User" picker. The list shows the first users.
3. Type `Al`. The `User` resource adds a 2-second delay to this search.
4. Before 2 seconds pass, click "Bob" in the list that is still open.

## Expected

The list stays closed and "Bob" stays picked.

## Actual

The list closes. After 2 seconds, the list opens again with the results for `Al`. The list covers the fields below it until the user clicks outside it.
