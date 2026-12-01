FROM python:3.8-slim
WORKDIR /app
COPY . .
RUN pip install --no-cache-dir     Flask==1.0.2     Werkzeug==0.16.1     Jinja2==2.11.3     MarkupSafe==2.0.1     itsdangerous==1.1.0     flask-cors==3.0.7     flask-oidc==1.4.0     marshmallow==2.16.3     pymongo==3.7.2     gunicorn==20.1.0
EXPOSE 4433
CMD ["gunicorn","--bind","0.0.0.0:4433","app.http.api.endpoints:app"]
