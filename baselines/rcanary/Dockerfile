ARG BASE_IMAGE
FROM ${BASE_IMAGE}

ARG RCANARY_COMMIT

LABEL org.opencontainers.image.title="rCanary SMT historical baseline"
LABEL org.opencontainers.image.source="https://github.com/Artisan-Lab/RAP"
LABEL org.opencontainers.image.revision="${RCANARY_COMMIT}"

ENV DEBIAN_FRONTEND=noninteractive \
    RUSTUP_HOME=/opt/rustup \
    CARGO_HOME=/opt/cargo \
    PATH=/opt/cargo/bin:${PATH} \
    CARGO_BUILD_JOBS=4 \
    CARGO_INCREMENTAL=0

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        build-essential \
        clang \
        libclang-dev \
        libz3-dev \
        z3 \
        cmake \
        ninja-build \
        pkg-config \
        python3 \
        time \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /opt/provenance && \
    dpkg-query -W > /opt/provenance/dpkg-packages.tsv && \
    z3 --version > /opt/provenance/z3-version.txt && \
    clang --version > /opt/provenance/clang-version.txt

RUN set -eux; \
    URL=https://static.rust-lang.org/rustup/archive/1.27.1/x86_64-unknown-linux-gnu/rustup-init; \
    curl -fsSL --retry 3 "$URL" -o /tmp/rustup-init; \
    curl -fsSL --retry 3 "$URL.sha256" -o /tmp/rustup-init.sha256; \
    HASH="$(awk 'NR==1 {print $1}' /tmp/rustup-init.sha256)"; \
    echo "$HASH  /tmp/rustup-init" | sha256sum -c -; \
    sha256sum /tmp/rustup-init > /opt/provenance/rustup-init.sha256; \
    chmod +x /tmp/rustup-init; \
    /tmp/rustup-init -y \
        --profile minimal \
        --default-toolchain none \
        --no-modify-path; \
    rm /tmp/rustup-init /tmp/rustup-init.sha256

RUN rustup toolchain install nightly-2024-10-12 \
        --profile minimal \
        --component rustc-dev,rust-src,llvm-tools-preview \
    && rustup default nightly-2024-10-12

ENV RUSTUP_TOOLCHAIN=nightly-2024-10-12

RUN rustc -vV > /opt/provenance/rustc-version.txt && \
    cargo -V > /opt/provenance/cargo-version.txt && \
    rustup component list --installed \
        > /opt/provenance/rust-components.txt && \
    printf '%s/lib\n' "$(rustc --print sysroot)" \
        > /etc/ld.so.conf.d/rust-nightly.conf && \
    ldconfig

COPY rcanary-upstream-source.tar.gz /tmp/rcanary.tar.gz

RUN mkdir -p /opt/rap-upstream && \
    tar -xzf /tmp/rcanary.tar.gz -C /opt/rap-upstream && \
    sha256sum /tmp/rcanary.tar.gz \
        > /opt/provenance/upstream-source.sha256 && \
    rm /tmp/rcanary.tar.gz

WORKDIR /opt/rap-upstream/rap

RUN cp Cargo.lock /opt/provenance/rcanary-Cargo.lock && \
    sha256sum Cargo.lock \
        > /opt/provenance/cargo-lock.sha256 && \
    cargo fetch --locked

RUN CARGO_TARGET_DIR=/tmp/rap-target \
    cargo install \
        --locked \
        --offline \
        --path . \
        --root /opt/cargo \
    && rm -rf /tmp/rap-target

RUN set -eux; \
    cmp Cargo.lock /opt/provenance/rcanary-Cargo.lock; \
    test -x /opt/cargo/bin/rap; \
    test -x /opt/cargo/bin/cargo-rap; \
    sha256sum /opt/cargo/bin/rap /opt/cargo/bin/cargo-rap \
        > /opt/provenance/binaries.sha256; \
    ldd /opt/cargo/bin/rap > /opt/provenance/rap-ldd.txt; \
    ldd /opt/cargo/bin/cargo-rap > /opt/provenance/cargo-rap-ldd.txt; \
    if grep -F 'not found' /opt/provenance/*-ldd.txt; then exit 1; fi; \
    cargo rap -help > /opt/provenance/rap-help.txt 2>&1; \
    printf '%s\n' "$RCANARY_COMMIT" \
        > /opt/provenance/upstream-commit.txt

WORKDIR /workspace

CMD ["bash"]
