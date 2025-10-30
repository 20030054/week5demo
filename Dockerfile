# Step 1: Use official Python 3.9 slim image as base
FROM python:3.9-slim

# Step 2: Set working directory inside the container
WORKDIR /app

# Step 3: Copy requirements.txt first and install dependencies
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# Step 4: Copy the rest of your application code
COPY . /app

# Step 5: Expose the port Flask will run on
EXPOSE 5000

# Step 6: Set environment variables for Flask
ENV FLASK_APP=app.py
ENV FLASK_ENV=development

# Step 7: Run the Flask application
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]

