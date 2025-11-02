FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]
"# no new changes"

<<<<<<< HEAD
# Step 6: Set the environment variable for Flask (optional, for production use)
ENV FLASK_APP=app.py
ENV FLASK_ENV=production

# Step 7: Set the command to run the Flask app
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]
# no new changes
=======
>>>>>>> 6326a362e72c4cad65a9f2e6a5cd5d96f493c927
