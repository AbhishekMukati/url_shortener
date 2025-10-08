# URL Shortener – Ruby on Rails

A simple URL shortening service built using Ruby on Rails as part of a skill assessment task.

## 🚀 Features
- Shorten any long URL via web form
- Redirect short links to the original URL
- Token-based authenticated API for short URL creation
- Swagger API documentation (via rswag)
- RSpec test coverage

## 🧩 Tech Stack
- Ruby 3.x
- Rails 7.x
- PostgreSQL or SQLite
- RSpec, Rswag

## ⚙️ Setup
```bash
bundle install
rails db:create db:migrate db:seed
rails server
