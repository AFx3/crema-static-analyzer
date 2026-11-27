FROM debian:12-slim
ARG DEBIAN_FRONTEND=noninteractive
ARG JOBS=4
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential ca-certificates curl git pkg-config libssl-dev clang-14 \
    llvm-14 cmake python3 time && rm -rf /var/lib/apt/lists/*
ENV RUSTUP_HOME=/opt/rustup CARGO_HOME=/opt/cargo RUSTUP_TOOLCHAIN=nightly-2024-10-11
ENV PATH=/opt/pincer/bin:/opt/cargo/bin:$PATH
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain none
RUN rustup toolchain install nightly-2024-10-11 --component rust-src --component rustc-dev --component llvm-tools-preview --component rustfmt-preview --component clippy-preview
ENV LD_LIBRARY_PATH=/opt/rustup/toolchains/nightly-2024-10-11-x86_64-unknown-linux-gnu/lib
COPY pincer-source.tar.gz /tmp/pincer-source.tar.gz
RUN tar -xzf /tmp/pincer-source.tar.gz -C /opt
WORKDIR /opt/pincer
RUN sha256sum Cargo.lock > /tmp/lock.sha256 && cargo fetch --locked && cargo build --release --locked --offline --jobs "$JOBS" && sha256sum -c /tmp/lock.sha256
RUN install -d /opt/pincer/bin && install -m 755 target/release/pincer target/release/cargo-pincer /opt/pincer/bin/ && ldd /opt/pincer/bin/pincer && ! ldd /opt/pincer/bin/pincer | grep -q 'not found'
RUN mkdir -p /opt/metadata && rustc -vV > /opt/metadata/rustc.txt && cargo -V > /opt/metadata/cargo.txt && dpkg-query -W > /opt/metadata/packages.tsv && sha256sum /opt/pincer/bin/* > /opt/metadata/binaries.sha256 && sha256sum Cargo.lock config/*.yaml > /opt/metadata/configuration.sha256
WORKDIR /workspace
CMD ["/bin/bash"]
