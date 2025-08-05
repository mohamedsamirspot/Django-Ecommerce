# Base image
FROM python:3.7-slim-bullseye

# Environment variables for Python
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Working directory
WORKDIR /app

# Install dependencies first (for caching)
COPY requirements.txt /app/
RUN pip install --upgrade pip && \
    pip install -r requirements.txt


# Copy the rest of the project
COPY . /app/

# Expose Django default port
EXPOSE 8000

# Run development server
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]



# To build the image, use:
# docker build -t my-django-app .
# To run the container, use:
# docker run -p 8000:8000 my-django-app