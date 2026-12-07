FROM debian:stable-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates curl util-linux && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 urbit

RUN curl -fL \
    https://urbit.org/install/linux-aarch64/latest \
    -o /tmp/urbit.tar.gz && \
    tar xzf /tmp/urbit.tar.gz \
        -C /usr/local/bin \
        --transform='s/.*/urbit/g' && \
    chmod 755 /usr/local/bin/urbit && \
    rm /tmp/urbit.tar.gz

WORKDIR /data
EXPOSE 8080

CMD ["sh", "-ec", "chown urbit:urbit /data; if [ -d comet ]; then exec runuser -u urbit -- urbit --http-port 8080 comet; else exec runuser -u urbit -- urbit --http-port 8080 -c comet; fi"]
