#!/bin/bash

echo "Setting up Django Backend..."

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Create MySQL database
mysql -u root -p << EOF
CREATE DATABASE meeting_summarizer_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
EOF

# Run migrations
python manage.py makemigrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Start Celery worker (in separate terminal)
# celery -A meeting_summarizer worker -l info

# Start Redis (in separate terminal)
# redis-server

# Start Django development server
# python manage.py runserver

echo "Setup complete! Follow the instructions above to start services."
