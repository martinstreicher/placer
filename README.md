# Placer
Short description and motivation.

## Usage
How to use my plugin.

## Installation
Add this line to your application's Gemfile:

```ruby
gem "placer"
```

And then execute:
```bash
$ bundle
```

Or install it yourself as:
```bash
$ gem install placer
```

## Installation (Non-Importmap)
If your application uses a bundler like `esbuild`, `webpack`, or `vite` instead of `importmap-rails`, follow these steps:

1.  Add the gem to your `Gemfile` as usual.
2.  Install the required Javascript dependencies in your `package.json`. These are normally provided by import maps but must be installed manually here:
    ```bash
    yarn add @hotwired/turbo-rails @hotwired/stimulus
    ```
3.  Import the engine's assets in your entry point (e.g., `app/javascript/application.js`):
    ```javascript
    import "placer"
    ```
    ```
    *Note: Ensure your bundler is configured to resolve gem paths (Rails default for `jsbundling-rails`).*

## Database Setup
Placer uses a private SQLite database (`db/placer.sqlite3`) to store its data isolated from your main application.

To initialize this database, run:
```bash
$ bundle exec rake placer:db:migrate
```

This must be run after installing the gem. It will create the database file in your application's `db/` directory.

## Contributing
Contribution directions go here.

## License
The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
