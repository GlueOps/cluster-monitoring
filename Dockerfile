FROM python:3.15.2-alpine@sha256:5958ff510401d845cd39ae2c4a56503425026b4a9b344d86df5454918adbee79

WORKDIR /app
COPY requirements.txt /app/
RUN pip install --upgrade pip && pip install -r requirements.txt

COPY monitoring_script.py /app/
COPY serviceconfig.py /app/

CMD [ "python", "-u", "monitoring_script.py" ]
