#!/bin/bash

echo "Setting up e-commerce project with Django + Next.js..."

# Start Docker services
docker-compose up -d

# Setup Django backend
cd apps/backend

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install Python dependencies
pip install -r requirements.txt

# Run migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

cd ../frontend

# Install Node.js dependencies
npm install

echo "Setup complete!"
echo "Backend: http://localhost:8000"
echo "Frontend: http://localhost:3000"
echo "PostgreSQL: localhost:5432"