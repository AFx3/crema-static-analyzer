ARG RUNTIME_BASE
FROM ${RUNTIME_BASE}

LABEL org.opencontainers.image.title="CREMA/CQPL paper qualified installation"
LABEL org.opencontainers.image.revision="0edaf89c8d5e39e5b719d853be3ecdc42a5db607"

COPY install /opt/cqpl
COPY verify.sh /opt/cqpl/verify.sh
ENV CQPL_PREFIX=/opt/cqpl
RUN bash /opt/cqpl/verify.sh /opt/cqpl
CMD ["bash", "/opt/cqpl/verify.sh", "/opt/cqpl"]
