# Sample API with Swagger Documentation

A simple FastAPI application with automatic Swagger documentation, containerized with Docker and Docker Compose.

## Features

- FastAPI framework with automatic OpenAPI/Swagger documentation
- RESTful API endpoints for CRUD operations on items
- Health check endpoint
- Search functionality
- Docker containerization
- Docker Compose for easy deployment

## API Endpoints

- `GET /` - Root endpoint with API information
- `GET /health` - Health check
- `GET /docs` - Swagger UI documentation
- `GET /redoc` - ReDoc documentation
- `GET /items` - Get all items
- `GET /items/{item_id}` - Get specific item
- `POST /items` - Create new item
- `PUT /items/{item_id}` - Update item
- `DELETE /items/{item_id}` - Delete item
- `GET /items/search/{query}` - Search items

## Quick Start with Docker Compose

1. **Build and run the application:**
   ```bash
   docker-compose up --build
   ```

2. **Access the API:**
   - API: http://localhost:8000
   - Swagger UI: http://localhost:8000/docs
   - ReDoc: http://localhost:8000/redoc

3. **Stop the application:**
   ```bash
   docker-compose down
   ```

## Development Setup (without Docker)

1. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

2. **Run the application:**
   ```bash
   python main.py
   ```

## API Usage Examples

### Create an item
```bash
curl -X POST "http://localhost:8000/items" \
     -H "Content-Type: application/json" \
     -d '{
       "name": "Sample Item",
       "description": "A sample item for testing",
       "price": 29.99,
       "is_available": true
     }'
```

### Get all items
```bash
curl -X GET "http://localhost:8000/items"
```

### Search items
```bash
curl -X GET "http://localhost:8000/items/search/sample"
```

## Project Structure

```
.
├── main.py              # FastAPI application
├── requirements.txt     # Python dependencies
├── Dockerfile          # Docker configuration
├── docker-compose.yml  # Docker Compose configuration
└── README.md           # This file
```

## Docker Commands

- **Build image:** `docker build -t sample-api .`
- **Run container:** `docker run -p 8000:8000 sample-api`
- **View logs:** `docker-compose logs -f`
- **Rebuild:** `docker-compose up --build --force-recreate`
