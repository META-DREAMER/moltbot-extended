# Extended Moltbot image with development tools and AI CLIs
FROM ghcr.io/moltbot/moltbot:main

# Switch to root for package installation
USER root

# Install system packages and GitHub CLI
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
    # Homebrew dependencies
    procps \
    file \
    && rm -rf /var/lib/apt/lists/*

# Install GitHub CLI (gh)
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg && \
    chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | tee /etc/apt/sources.list.d/github-cli.list > /dev/null && \
    apt-get update && \
    apt-get install -y gh && \
    rm -rf /var/lib/apt/lists/*

# Create symlink for fd (Debian names it fdfind)
RUN ln -sf /usr/bin/fdfind /usr/bin/fd

# Set zsh as default shell for node user
RUN chsh -s /usr/bin/zsh node

# Switch to node user for user-level installations
USER node
WORKDIR /home/node

# Set up PATH for user installations (including Homebrew)
ENV PATH="/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:/home/node/.local/bin:/home/node/.npm-global/bin:/home/node/.cargo/bin:${PATH}"
ENV HOMEBREW_NO_ANALYTICS=1
ENV HOMEBREW_NO_AUTO_UPDATE=1

# Configure npm to use local directory for global packages
RUN mkdir -p /home/node/.npm-global && \
    npm config set prefix '/home/node/.npm-global'

# Install Homebrew (Linuxbrew)
RUN NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install uv (Python package manager from Astral)
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# Install Claude Code CLI
RUN curl -fsSL https://claude.ai/install.sh | bash

# Install Node.js-based AI CLIs using npm
RUN npm install -g @google/gemini-cli opencode-ai@latest

# Create zsh configuration with proper PATH
RUN echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> /home/node/.zshrc && \
    echo 'export PATH="/home/node/.local/bin:/home/node/.npm-global/bin:/home/node/.cargo/bin:$PATH"' >> /home/node/.zshrc && \
    echo 'export SHELL=/usr/bin/zsh' >> /home/node/.zshrc && \
    echo 'export HOMEBREW_NO_ANALYTICS=1' >> /home/node/.zshrc && \
    echo 'export HOMEBREW_NO_AUTO_UPDATE=1' >> /home/node/.zshrc

# Set default shell environment
ENV SHELL=/usr/bin/zsh

# Keep the original entrypoint/command from base image
