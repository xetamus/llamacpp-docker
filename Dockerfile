FROM python:3.10

RUN apt update && apt install -y vim bash-completion

RUN pip install --upgrade pip
RUN pip install -U huggingface_hub
RUN pip install -U transformers

COPY llama.cpp /work
WORKDIR /work

RUN pip install -U -r requirements/requirements-all.txt
