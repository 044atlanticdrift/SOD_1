FROM python:3.12-slim

WORKDIR /project
COPY requirements.txt ./
RUN python -m pip install --no-cache-dir -r requirements.txt

EXPOSE 8888
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
