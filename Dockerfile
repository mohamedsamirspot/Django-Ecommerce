# Use Python 3.7 as the base image
FROM python:3.7-slim-bullseye

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Create and set working directory
WORKDIR /app

# Copy project files
COPY . /app/

# Create and activate virtual environment
RUN python -m venv /env
ENV PATH="/env/bin:$PATH"

# Upgrade pip and install dependencies
RUN /env/bin/pip install --upgrade pip setuptools==58 wheel
RUN /env/bin/pip install -r /app/requirements.txt

# Run migrations and collect static files
RUN /env/bin/python manage.py makemigrations
RUN /env/bin/python manage.py migrate
RUN /env/bin/python manage.py collectstatic --noinput

# Expose the port the app runs on
EXPOSE 8000

# Command to run the application
CMD ["/env/bin/python", "manage.py", "runserver", "0.0.0.0:8000"]