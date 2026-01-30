FROM python:3.10-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=4000

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
  && rm -rf /var/lib/apt/lists/*

# Install dtale vulnerable version + pin Dash to 2.x to avoid Dash 3 breaking component_loader
RUN pip install --no-cache-dir \
    dtale==3.10.0 \
    "dash==2.18.2" \
    pandas \
    flask \
    itsdangerous

RUN useradd -m dtaleuser
USER dtaleuser
WORKDIR /home/dtaleuser

EXPOSE 4000

CMD sh -lc "dtale --host 0.0.0.0 --port ${PORT} --auth"
