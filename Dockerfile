FROM python:3.11-slim as builder  
WORKDIR /app  
COPY app/requirements.txt .  
RUN pip install --no-cache-dir -r requirements.txt 

FROM python:3.11-slim 
ARG APP_VERSION=1.0.0  

RUN useradd --create-home --shell /bin/bash pilot 
WORKDIR /app 

COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages 
COPY app/ . 

ENV APP_VERSION=${APP_VERSION}  
USER pilot  
EXPOSE 5000 
 
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \  
  CMD curl -f http://localhost:5000/health || exit 1 
 
CMD ["python", "app.py"]