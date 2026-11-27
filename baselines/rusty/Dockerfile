FROM debian:12-slim

LABEL org.opencontainers.image.title="CQPL RQ3 - RUSTY"
LABEL org.opencontainers.image.source="https://doi.org/10.5281/zenodo.16677331"

ARG DEBIAN_FRONTEND=noninteractive
ARG JOBS=4

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# System dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    git \
    cmake \
    ninja-build \
    python3 \
    unzip \
    pkg-config \
    clang-16 \
    llvm-16 \
    llvm-16-dev \
    llvm-16-tools \
    lld-16 \
    libclang-16-dev \
    libz3-dev \
    libzstd-dev \
    zlib1g-dev \
    libtinfo-dev \
    libffi-dev \
    libdw-dev \
    libelf-dev \
    time \
    && rm -rf /var/lib/apt/lists/*

# Isolated LLVM environment
ENV LLVM_HOME=/usr/lib/llvm-16
ENV LLVM_DIR=/usr/lib/llvm-16/lib/cmake/llvm
ENV Z3_DIR=/usr

ENV RUSTUP_HOME=/opt/rustup
ENV CARGO_HOME=/opt/cargo
ENV RUSTUP_TOOLCHAIN=nightly-2023-07-27

ENV PATH=/opt/rusty/bin:/opt/cargo/bin:/usr/lib/llvm-16/bin:$PATH

# Verify compiler configuration
RUN cmake --version \
    && clang-16 --version \
    && llvm-config-16 --version \
    && llvm-config-16 --has-rtti \
    && llvm-config-16 --shared-mode

# Historical Rust compiler
RUN curl --proto '=https' --tlsv1.2 -fsSL \
    https://sh.rustup.rs \
    -o /tmp/rustup-init.sh \
    && bash /tmp/rustup-init.sh \
        -y \
        --no-modify-path \
        --profile minimal \
        --default-toolchain nightly-2023-07-27 \
    && rm /tmp/rustup-init.sh \
    && rustc -vV \
    && cargo --version

# Official RUSTY artifact
COPY rusty-master.zip /tmp/rusty-master.zip

RUN echo 'cfe6377dca6f740b77284de8e8013fbc  /tmp/rusty-master.zip' \
    | md5sum -c \
    && unzip -q /tmp/rusty-master.zip -d /opt \
    && rm /tmp/rusty-master.zip

WORKDIR /opt/rusty-master

# Build the original bundled SVF
RUN cmake \
    -S /opt/rusty-master/SVF \
    -B /opt/build/svf \
    -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=/opt/svf \
    -DLLVM_DIR="${LLVM_DIR}" \
    -DZ3_DIR="${Z3_DIR}" \
    -DBUILD_SHARED_LIBS=ON \
    -DSVF_ENABLE_ASSERTIONS=ON \
    && cmake --build /opt/build/svf --parallel "${JOBS}" \
    && cmake --install /opt/build/svf

ENV SVF_DIR=/opt/svf
ENV LD_LIBRARY_PATH=/opt/svf/lib:/opt/svf/lib/x86_64-linux-gnu:/usr/lib/llvm-16/lib

# Minimal compiler compatibility patch.
COPY patches/0001-lattice-exhaustiveness.patch /tmp/rusty.patch

RUN patch --batch --forward -p1 < /tmp/rusty.patch

# Build the original RUSTY backend
RUN SVF_CONFIG="$(find /opt/svf -name SVFConfig.cmake -print -quit)" \
    && test -n "$SVF_CONFIG" \
    && cmake \
        -S /opt/rusty-master/Rusty \
        -B /opt/build/rusty \
        -G Ninja \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX=/opt/rusty \
        -DLLVM_DIR="${LLVM_DIR}" \
        -DSVF_DIR="$(dirname "$SVF_CONFIG")" \
        -DZ3_DIR="${Z3_DIR}" \
    && cmake --build /opt/build/rusty --parallel "${JOBS}" \
    && cmake --install /opt/build/rusty

# Build the original standalone LLVM-IR frontend
RUN rustc \
    --edition=2021 \
    -C opt-level=3 \
    /opt/rusty-master/src/main.rs \
    -o /opt/rusty/bin/cargo-rusty

# Install the original C/C++ wrapper
RUN install -m 755 \
    /opt/rusty-master/scripts/cc.py \
    /opt/cargo/bin/cc.py

# Validate backend installation
RUN test -x /opt/rusty/bin/rusty \
    && ldd /opt/rusty/bin/rusty \
    && ! ldd /opt/rusty/bin/rusty | grep -q 'not found'

# Record experimental provenance
RUN mkdir -p /opt/metadata \
    && rustc -vV > /opt/metadata/rustc.txt \
    && clang-16 --version > /opt/metadata/clang.txt \
    && cmake --version > /opt/metadata/cmake.txt \
    && dpkg-query -W > /opt/metadata/packages.tsv \
    && sha256sum /opt/rusty/bin/* > /opt/metadata/binaries.sha256

WORKDIR /workspace

CMD ["/bin/bash"]
