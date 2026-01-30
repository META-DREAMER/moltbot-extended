# Extended Moltbot image with development tools and AI CLIs
FROM ghcr.io/moltbot/moltbot:main

# Switch to root for package installation
USER root

# Install system packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    # Shell
    zsh \
    # Media processing
    ffmpeg \
    imagemagick \
    # Build tools
    build-essential \
    python3 \
    python3-pip \
    python3-venv \
    # CLI utilities
    jq \
    curl \
    git \
    wget \
    unzip \
    ripgrep \
    fd-find \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Create symlink for fd (Debian names it fdfind)
RUN ln -sf /usr/bin/fdfind /usr/bin/fd

# Switch to node user for user-level installations
USER node
WORKDIR /home/node

# Set up PATH for user installations
ENV PATH="/home/node/.local/bin:/home/node/.bun/bin:/home/node/.cargo/bin:${PATH}"

# Install bun
RUN curl -fsSL https://bun.sh/install | bash

# Install uv (Python package manager from Astral)
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# Install Claude Code CLI
RUN curl -fsSL https://claude.ai/install.sh | bash

# Install Node.js-based AI CLIs using bun
RUN /home/node/.bun/bin/bun install -g @google/gemini-cli opencode-ai@latest

# Set zsh as default shell for node user
USER root
RUN chsh -s /usr/bin/zsh node

# Create basic zsh configuration
USER node
RUN echo 'export PATH="/home/node/.local/bin:/home/node/.bun/bin:/home/node/.cargo/bin:$PATH"' >> /home/node/.zshrc && \
    echo 'export SHELL=/usr/bin/zsh' >> /home/node/.zshrc

# Set default shell environment
ENV SHELL=/usr/bin/zsh

# Keep the original entrypoint/command from base image
