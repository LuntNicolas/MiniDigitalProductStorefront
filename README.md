# Mini Digital Product Storefront API

A REST API built with Ruby on Rails.

## Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /products | All products |
| GET | /products/:id | Single product |
| POST | /products | Create product |
| DELETE | /products/:id | Delete product |
| GET | /orders | All orders |
| POST | /orders | Place an order |

## Setup

```bash
bundle install
rails db:create db:migrate db:seed
rails server
```

## Tests

```bash
rails test
```

## Tech Stack
- Ruby on Rails 8
- SQLite
- REST API (JSON)
