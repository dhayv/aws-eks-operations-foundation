FROM python:3.12-slim@sha256:7a8b475003c4fe15a2cd4e55e5cfc2f3560bdc9333d624f24cdd6d4340fd7a17

RUN useradd --uid 1000 --gid 100 --create-home --shell /bin/bash jovyan

# Install the additional packages needed for AWS and PostgreSQL access.
COPY requirements.txt /tmp/requirements.txt

RUN python -m pip install \
      --no-cache-dir \
      --requirement /tmp/requirements.txt && \
    rm /tmp/requirements.txt

USER 1000:100
WORKDIR /home/jovyan/work

EXPOSE 8888

CMD ["sh", "-c", "exec jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --ServerApp.token=\"$JUPYTER_TOKEN\" --ServerApp.allow_remote_access=True"]
