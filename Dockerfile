FROM alpine:3.21.5@sha256:5405e8f36ce1878720f71217d664aa3dea32e5e5df11acbf07fc78ef5661465b

# Update the package repository and install dependencies
RUN apk --no-cache update && \
    apk --no-cache upgrade

# Set the working directory
WORKDIR /app

# Copy the application binary and configuration
COPY hermes /app/hermes
COPY configs /app/configs

# Set the entrypoint to run the hermes application
ENTRYPOINT ["/app/hermes"]

# Default command when container starts
CMD ["server"]
