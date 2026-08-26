FROM dhi.io/datascience-notebook@sha256:98b3702c8990c6a2ae95b10eb97cae69ce455dcd1bb6a65533bb4738ec0aae61

# The image uses the non-root jovyan user.
USER 1000:100

# Install the additional packages needed for AWS and PostgreSQL access.
COPY --chown=1000:100 requirements.txt /tmp/requirements.txt

RUN python -m pip install \
      --user \
      --no-cache-dir \
      --requirement /tmp/requirements.txt && \
    rm /tmp/requirements.txt

WORKDIR /home/jovyan/work
