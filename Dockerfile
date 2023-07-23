FROM ubuntu:22.04
RUN apt update && apt install -y gcc cmake
WORKDIR /build
COPY . /code
RUN cd /build && cmake -DCMAKE_BUILD_TYPE=Release /code &&  cmake --build . --target install --config Release
RUN apt purge gcc cmake -y && apt autoremove --purge -y && apt-get autoclean && rm -rf /code /build
WORKDIR /root
ENTRYPOINT ["/usr/bin/ntripcaster"]

