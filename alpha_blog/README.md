# Alpha Blog

A multi-user blogging application built during **Sections 3-7** of [The Complete Ruby on Rails Developer Course](https://www.udemy.com/course/the-complete-ruby-on-rails-developer-course/) by Mashrur Hossain.

Users can sign up, create articles, assign categories, and manage their profiles. Includes authentication, admin authorization, and a Bootstrap-styled UI.

## Tech Stack

- Ruby 4.0.1
- Rails 8.1.3
- SQLite3 (development/test)
- PostgreSQL (production)
- Bootstrap 5 (via cssbundling-rails)
- Hotwire (Turbo + Stimulus)

## Features

- User signup and session-based authentication (`has_secure_password` with bcrypt)
- Article CRUD with validations
- Category management (admin-only creation/editing)
- Many-to-many relationship between Articles and Categories
- Admin role with elevated permissions (edit/delete any article or user)
- Gravatar profile images
- Pagination with will_paginate
- Responsive Bootstrap UI with dark navbar, card layouts, and flash messages

## Setup

### Prerequisites

- Ruby 4.0.1
- Node.js and Yarn (for CSS asset compilation)
- SQLite3

### Installation

```bash
cd alpha_blog

# Install Ruby dependencies
bundle install

# Install Node dependencies (for Bootstrap/Sass compilation)
yarn install

# Create and migrate the database
rails db:create
rails db:migrate

# (Optional) Seed the database
rails db:seed
```

## Running the Application

```bash
# Start the Rails server
bin/dev
```

This uses `Procfile.dev` to start both the Rails server and the CSS build watcher. The app will be available at `http://localhost:3000`.

Alternatively, to run the server without CSS watching:

```bash
rails server
```

## Running Tests

```bash
# Run the full test suite
rails test

# Run only model (unit) tests
rails test test/models/

# Run only controller (functional) tests
rails test test/controllers/

# Run only integration tests
rails test test/integration/
```

## Test Coverage

| Type | File | Tests |
|------|------|-------|
| Unit | `test/models/category_test.rb` | Category validations (presence, uniqueness, length) |
| Functional | `test/controllers/categories_controller_test.rb` | Index, new, create (admin and non-admin) |
| Integration | `test/integration/create_category_test.rb` | Category creation success and failure |
| Integration | `test/integration/create_new_article_test.rb` | Article creation success and failure |
| Integration | `test/integration/list_categories_test.rb` | Categories listing page |
| Integration | `test/integration/sign_up_test.rb` | Signup, login success and failure |

## Models

- **User** — username, email, password_digest, admin flag. Has many articles (cascade delete).
- **Article** — title, description. Belongs to user. Has many categories through article_categories.
- **Category** — name. Has many articles through article_categories.
- **ArticleCategory** — Join table linking articles and categories.

## Key Routes

| Path | Description |
|------|-------------|
| `/` | Home page (redirects to articles if logged in) |
| `/about` | About page |
| `/signup` | User registration |
| `/login` | User login |
| `/logout` | User logout (DELETE) |
| `/articles` | Articles listing and CRUD |
| `/users` | Users listing and profiles |
| `/categories` | Categories listing and CRUD (admin-only for create/edit) |
