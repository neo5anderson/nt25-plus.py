# FROM debian:trixie-slim
FROM jre:17-slim-l

WORKDIR /root

# jre
ENV LANG=C.utf8
ENV LC_ALL=C.utf8
ENV TZ=Asia/Shanghai
ENV JAVA_HOME=/opt/java/openjdk
ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

COPY --from=eclipse-temurin:17-jre-noble $JAVA_HOME $JAVA_HOME

# fonts
RUN set -eux; \
  apt update; \
  apt install -y fontconfig fonts-dejavu; \
  ln -s $JAVA_HOME/bin/* /usr/local/bin/; \
  rm -rf /var/lib/apt/lists/* \
    /usr/share/man/* \
    /usr/share/doc/* \
    /usr/share/info/* \
    /var/cache/* \
    /tmp/*

# CMD ["java", "-version"]

# ffmpeg
COPY ffmpeg.tar.gz /root

RUN set -eux; \
  cd /root; \
  tar zxf ffmpeg.tar.gz; \
  cd trixie; \
  ./install; \
  cd /root; \
  rm -rf *; \
  rm -rf /var/lib/apt/lists/* \
    /usr/share/man/* \
    /usr/share/doc/* \
    /usr/share/info/* \
    /var/cache/* \
    /tmp/*

CMD ["ef", "-v"]
