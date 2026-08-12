# Students Projects

Ruby OOP exercises from **Section 2 - The Ruby Programming Language** of [The Complete Ruby on Rails Developer Course](https://www.udemy.com/course/the-complete-ruby-on-rails-developer-course/).

Covers object-oriented programming fundamentals: classes, modules, mixins, and password hashing with bcrypt.

## Files

| File | Description |
|------|-------------|
| `student.rb` | `Student` class with attributes: first_name, last_name, email, username, password |
| `crud.rb` | `Crud` module with bcrypt-based password hashing, verification, and user authentication |
| `main.rb` | Test driver that demonstrates the Crud module's bulk user hashing |

## Concepts Covered

- Class definition with `attr_accessor`
- Module definition and `include` (mixins)
- The `bcrypt` gem for secure password hashing and verification
- Instance vs module methods

## Dependencies

```bash
gem install bcrypt
```

## Running

```bash
ruby main.rb
ruby student.rb
```
