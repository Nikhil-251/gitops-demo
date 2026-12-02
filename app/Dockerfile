FROM python:3.12-slim
WORKDIR /app
COPY app.py .
ARG VERSION=dev
ENV APP_VERSION=${VERSION}
EXPOSE 8080
USER 1000
CMD ["python", "app.py"]
