FROM python:3.11.0-alpine3.15

RUN /usr/sbin/adduser -g python -D python

USER python
RUN /usr/local/bin/python -m venv /home/python/venv

COPY --chown=python:python requirements.txt /home/python/qualys-deployment/requirements.txt
RUN /home/python/venv/bin/pip install --no-cache-dir --requirement /home/python/qualys-deployment/requirements.txt

ENV APP_VERSION="2021.4" \
    PATH="/home/python/venv/bin:${PATH}" \
    PYTHONUNBUFFERED="1" \
    TZ="Etc/UTC"

COPY --chown=python:python deploy-to-aws.py /home/python/qualys-deployment/deploy-to-aws.py

LABEL org.opencontainers.image.authors="William Jackson <wjackson@informatica.com>" \
      org.opencontainers.image.source="https://github.com/informatica-na-presales-ops/qualys-deployment" \
      org.opencontainers.image.version="${APP_VERSION}"
