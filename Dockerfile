# syntax=docker/dockerfile:1.7-labs

ARG IMAGE
ARG TAG

# ------------------------------------------------------------------------------
# base stage
FROM ${IMAGE}:${TAG} AS base
LABEL maintainer="Ben McDonald, https://github.com/mebmc/dotfiles"

RUN groupadd -g 999 user \
  && useradd -m --uid 999 -d /home/user -s /bin/bash -g user user

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
  && apt-get install --no-install-recommends -y \
  apt-transport-https \
  bash \
  bzip2 \
  ca-certificates \
  curl \
  fish \
  git \
  gnupg \
  gzip \
  less \
  unzip \
  vim \
  wget \
  zip \
  zsh \
  && rm -rf /var/lib/apt/lists/* \
  && rm -rf /var/log/*

ENV MISE_DATA_DIR="/mise"
ENV MISE_CONFIG_DIR="/mise"
ENV MISE_CACHE_DIR="/mise/cache"
ENV MISE_INSTALL_PATH="/usr/local/bin/mise"
ENV PATH="/mise/shims:$PATH"
RUN mkdir /mise \
  &&  install -dm 755 /etc/apt/keyrings \
  && wget -qO - https://mise.jdx.dev/gpg-key.pub | gpg --dearmor > /etc/apt/keyrings/mise-archive-keyring.gpg \
  && echo "deb [signed-by=/etc/apt/keyrings/mise-archive-keyring.gpg] https://mise.jdx.dev/deb stable main" > /etc/apt/sources.list.d/mise.list \
  && apt-get update && apt-get install --no-install-recommends -y mise && rm -rf /var/lib/apt/lists/* && rm -rf /var/log/* \
  && mise settings add trusted_config_paths "/home/user" \
  && mise settings add idiomatic_version_file_enable_tools python \
  && chown -R user:user /mise \
  && chmod -R 2777 /mise \
  && rm -rf /tmp/*

RUN apt-get update \
  && apt-get install --no-install-recommends -y \
  bat \
  fd-find \
  fzf \
  neovim \
  ripgrep \
  starship \
  zoxide \
  && rm -rf /var/lib/apt/lists/* \
  && rm -rf /var/log/*

RUN mkdir /builds \
  && chmod 0755 /etc/profile.d \
  && chown -R user:user /builds \
  && chown -R user:user /opt \
  && rm -rf /tmp/*

RUN mkdir /var/www \
  && chsh -s /bin/bash www-data \
  && usermod --append --groups user www-data \
  && chown -R www-data:www-data /var/www

WORKDIR /home/user

USER user

ARG JJ_VERSION
RUN echo "Installing jj ${JJ_VERSION}" \
  && mise use --global jj@${JJ_VERSION} \
  && mise settings add idiomatic_version_file_enable_tools jj \
  && mise cache clear

# ARG NODE_VERSION
# RUN echo "Installing node ${NODE_VERSION}" \
#   && mise use --global node@${NODE_VERSION} \
#   && mise settings add idiomatic_version_file_enable_tools node \
#   && mise cache clear

CMD ["/usr/bin/fish", "--login"]

# ------------------------------------------------------------------------------
# default stage
FROM base AS dotfiles

COPY --parents --chown=user:user bash/./* /home/user/
COPY --parents --chown=user:user fish/./* /home/user/
COPY --parents --chown=user:user jujutsu/./* /home/user/
COPY --parents --chown=user:user mise/./* /home/user/
COPY --parents --chown=user:user starship/./* /home/user/
COPY --parents --chown=user:user tmux/./* /home/user/
COPY --parents --chown=user:user utils/./* /home/user/
COPY --parents --chown=user:user vim/./* /home/user/
COPY --parents --chown=user:user zsh/./* /home/user/

RUN echo "Installing python" \
  && mise install python \
  && mise settings add idiomatic_version_file_enable_tools python \
  && mise cache clear

RUN echo "Installing node" \
  && mise install node \
  && mise settings add idiomatic_version_file_enable_tools node \
  && mise cache clear

# ------------------------------------------------------------------------------
# default stage
FROM dotfiles AS llm

RUN npm install -g @anthropic-ai/claude-code \
  && npm install -g @openai/codex

# ------------------------------------------------------------------------------
# default stage
FROM llm AS default
