# Runs the selector with the map recorded for sqlglot at eb11aec, on linux/amd64 without a network.
# The base image is the one the map was recorded in: its Python version must match the map.
FROM python:3.13-slim@sha256:e48f59cdba69a3cbd9ed2cf0f348d90d45a8d350d98134cf1070bc106ee9ed90
COPY selector.py /app/selector.py
COPY app /app/app
COPY map /app/map
CMD ["python", "-I", "-S", "-B", "/app/selector.py"]
