FROM alpine:latest

RUN apk add --no-cache git python3 py3-pip && \
    git clone https://github.com/alexbers/mtprotoproxy /mtproto && \
    cd /mtproto && \
    pip3 install cryptography

WORKDIR /mtproto

EXPOSE 443

CMD ["python3", "mtprotoproxy.py"]