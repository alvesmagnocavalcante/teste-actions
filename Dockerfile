FROM python:3.15-slim

WORKDIR /app
COPY main.py ./
COPY index.html ./

EXPOSE 8000
CMD ["python", "main.py"]
