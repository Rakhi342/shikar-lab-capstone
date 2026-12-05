FROM python:3.12-slim

RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home app
USER app
WORKDIR /home/app
COPY app.py .
EXPOSE 8000
CMD ["python", "app.py"]
