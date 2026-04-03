# Use a lightweight official Python 3.11 image
FROM python:3.11-slim

# Set the working directory inside the container
# All following commands will run from /app
WORKDIR /app

# Copy the dependency list into the container
# This is done before copying the source code to leverage Docker layer caching
COPY requirements.txt .

# Install Python dependencies
# --no-cache-dir reduces image size by not storing pip cache
RUN pip install --no-cache-dir -r requirements.txt

# Copy the Flask application code into the container
COPY app.py .

# Copy static files (images, PDFs, etc.) into the container
# These files will be served by the Flask API
COPY static ./static

# Expose port 8080 so the container can accept external connections
EXPOSE 8080

# Command to run when the container starts
# This launches the Flask application
CMD ["python", "app.py"] 
