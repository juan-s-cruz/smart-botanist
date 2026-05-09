# Use Debian Bookworm Slim to match Raspberry Pi OS Lite
FROM debian:trixie-slim

# Set working directory
WORKDIR /smart-botanist

# Install Python and essential build tools
# We include build-essential in case your python libs need to compile C extensions
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    python3-venv \
    build-essential \
    libffi-dev \
    libssl-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Create a virtual environment to mirror best practices on the Pi
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Copy your requirements file and install dependencies
# This ensures your local x86 environment stays synced with your project needs
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Default to bash for an interactive development experience
CMD ["/bin/bash"]