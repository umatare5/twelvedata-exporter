# Dockerfile for twelvedata-exporter

FROM scratch

# dockers_v2 lays the build context out as linux/<arch>/<binary>
ARG TARGETPLATFORM

# Copy ca-certificates for HTTPS requests to the Twelve Data API
COPY --from=alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/

# Copy the pre-built binary from GoReleaser
COPY $TARGETPLATFORM/twelvedata-exporter /twelvedata-exporter

# extra_files in .goreleaser.yml is what puts these in the build context
COPY LICENSE NOTICE /

# Create a non-root user (using numeric ID for scratch image)
USER 65534:65534

# Declare the port; publishing it still requires docker run -p
EXPOSE 10016

# Set the entrypoint. No CMD: a default argument of --help would make the
# documented `docker run … ghcr.io/umatare5/twelvedata-exporter` print help and
# exit instead of starting the exporter.
ENTRYPOINT ["/twelvedata-exporter"]
