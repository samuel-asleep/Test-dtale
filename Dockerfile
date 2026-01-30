FROM python:3.11-slim

# Basic environment settings
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=4000

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
  && rm -rf /var/lib/apt/lists/*

# Install vulnerable dtale version
RUN pip install --no-cache-dir \
    dtale==3.10.0 \
    pandas \
    flask \
    itsdangerous

# Create non-root user
RUN useradd -m dtaleuser
USER dtaleuser
WORKDIR /home/dtaleuser

# Expose port (for local use; Koyeb uses $PORT automatically)
EXPOSE 4000

# Start dtale with authentication enabled
CMD sh -lc "dtale --host 0.0.0.0 --port ${PORT} --auth"
