# The Complete Ruby on Rails Developer Course

Code produced while following [The Complete Ruby on Rails Developer Course](https://www.udemy.com/course/the-complete-ruby-on-rails-developer-course/) by Mashrur Hossain on Udemy.

## Structure

```
.
├── authenticator.rb          # Console-based login authenticator script
├── area_code_dictionary.rb   # Console-based area code lookup script
├── StudentsProjects/          # Ruby OOP exercises (classes, modules, mixins)
└── alpha_blog/                # Full Rails blogging application
```

## Course Progress

### Completed Sections

- [x] **Section 1 - Introduction and Setup**
  Development environment setup and web application previews.

- [x] **Section 2 - The Ruby Programming Language**
  Core Ruby concepts through standalone scripts:
  - `authenticator.rb` — Login system with credential validation and attempt limits
  - `area_code_dictionary.rb` — Hash-based city-to-area-code lookup
  - `StudentsProjects/` — Object-oriented programming with classes, modules, bcrypt password hashing, and mixins

- [x] **Section 3 - Introduction to Ruby on Rails**
  Created the Alpha Blog Rails application, configured routes, set up MVC structure, Git version control, and production deployment basics.

- [x] **Section 4 - CRUD Operations in Ruby on Rails**
  Built full Create, Read, Update, and Delete functionality for articles with database migrations, model validations, forms, flash messages, and view partials.

- [x] **Section 5 - Styling for your Rails Application**
  Integrated Bootstrap 5, built a responsive navbar, homepage jumbotron, card-based article layouts, pagination with will_paginate, and styled forms/validation messages.

- [x] **Section 6 - Associations and Authentication Systems**
  Added User model with `has_secure_password`, one-to-many associations (User has many Articles), session-based login/logout, authorization (owner and admin roles), Gravatar profile images, pagination, and cascade deletion.

- [x] **Section 7 - Many-To-Many Associations and Automated Testing**
  Added Category model with many-to-many relationship to Articles through a join table. Wrote unit tests (model validations), functional tests (controller actions), and integration tests (signup, login, article creation, category management).

### Remaining Sections

- [ ] **Section 8 - Real-time Rails - MessageMe Chat Application**
  ActionCable, WebSocket protocol, real-time messaging, Semantic-UI frontend.

- [ ] **Section 9 - Stock Tracker Social Media Application**
  Devise authentication, API integration, Ajax, self-referential associations, search functionality.

- [ ] **Section 10 - Email, Custom Payment Functionality, and File Uploads**
  Email system, Stripe payment integration, image uploads with Active Storage, AWS S3.

- [ ] **Section 11 - SaaS Project Management Application**
  Multi-tenancy, Stripe subscriptions, team invitations, tiered access, AWS storage.

- [ ] **Section 12 - Material Design Frontend (Bonus)**
  University App using MaterializeCSS, an alternative beginner-friendly Rails app.

## Running the Ruby Scripts

```bash
ruby authenticator.rb
ruby area_code_dictionary.rb
```

## Running the Rails Application

See [alpha_blog/README.md](alpha_blog/README.md) for setup and run instructions.
