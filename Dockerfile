FROM python:3.10-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=4000 \
    DTALE_CONFIG=/etc/dtale/dtale.ini

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
  && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    dtale==3.10.0 \
    "dash==2.18.2" \
    "dash-daq==0.6.0" \
    pandas \
    flask \
    itsdangerous

# Add dtale config
RUN mkdir -p /etc/dtale
COPY dtale.ini /etc/dtale/dtale.ini

RUN useradd -m dtaleuser
USER dtaleuser
WORKDIR /home/dtaleuser

EXPOSE 4000

CMD sh -lc "dtale --host 0.0.0.0 --port ${PORT}"
