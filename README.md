# Pereplet Rails Application

This is the Ruby on Rails implementation of the Pereplet photobook creation service.

## Overview

Pereplet is a web service for creating photobooks with the help of artificial intelligence. Users can upload photos, automatically sort them with AI, and create professionally designed photobooks.

## Technology Stack

- **Backend and Frontend**: Ruby on Rails (monolithic application with built-in frontend)
- **Database**: PostgreSQL
- **Caching**: Redis
- **Background Jobs**: Sidekiq
- **File Storage**: Local storage / S3
- **AI Service**: Python (FastAPI) - remains unchanged
- **Web Server**: Nginx

## Development Setup

### Prerequisites

- Ruby 3.1.0
- Rails 7.2+
- PostgreSQL 13+
- Redis 6+
- Docker and Docker Compose

### Setup Instructions

1. Clone the repository
2. Navigate to the project directory
3. Run `docker-compose build`
4. Run `docker-compose up -d`
5. Run database migrations: `docker-compose exec web rails db:create db:migrate`

### Running the Application

```bash
docker-compose up
```

The application will be available at http://localhost:3000

## Project Structure

```
pereplet-rails/
├── app/
│   ├── assets/
│   ├── channels/
│   ├── controllers/
│   ├── helpers/
│   ├── javascript/
│   ├── jobs/
│   ├── mailers/
│   ├── models/
│   ├── services/
│   ├── views/
│   └── workers/
├── config/
├── db/
├── lib/
├── log/
├── public/
├── storage/
├── test/
├── tmp/
└── vendor/
```

## Main Models

- **User** - User management and authentication
- **Project** - Photobook projects management
- **Photo** - Photo management
- **Order** - Order management

## API Endpoints

### Authentication
- POST /api/v1/auth/register - User registration
- POST /api/v1/auth/login - User login
- POST /api/v1/auth/logout - User logout
- POST /api/v1/auth/refresh - Token refresh

### Users
- GET /api/v1/users/profile - Get user profile
- PUT /api/v1/users/profile - Update user profile

### Projects
- GET /api/v1/projects - Get list of projects
- POST /api/v1/projects - Create new project
- GET /api/v1/projects/{id} - Get project by ID
- PUT /api/v1/projects/{id} - Update project
- DELETE /api/v1/projects/{id} - Delete project
- POST /api/v1/projects/{id}/sort - AI-sort photos in project

### Photos
- POST /api/v1/photos/upload - Upload photos
- GET /api/v1/photos/{id} - Get photo information
- DELETE /api/v1/photos/{id} - Delete photo
- PUT /api/v1/photos/{id} - Update photo information
- POST /api/v1/photos/import/yandex - Import from Yandex.Disk
- POST /api/v1/photos/import/google - Import from Google Drive

### Orders
- POST /api/v1/orders - Create order
- GET /api/v1/orders/{id} - Get order information
- PUT /api/v1/orders/{id}/status - Update order status
- POST /api/v1/orders/{id}/pay - Pay for order

## Development Sessions

Development progress is tracked in the [development-sessions](../development-sessions/) directory.