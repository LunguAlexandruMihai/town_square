# Dockerfile
FROM ruby:3.4 AS base

# Install OS packages
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
      build-essential \
      libpq-dev \
      curl \
      git \
      && rm -rf /var/lib/apt/lists/*

# Install Node.js (latest LTS)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs

# Install Yarn
RUN npm install -g yarn

# Set working directory
WORKDIR /app

# Pre-copy Gemfiles so bundle install can be cached
COPY Gemfile Gemfile.lock ./

# Install gems
RUN bundle install

# Now copy the rest of the app
COPY . .

# Ensure entrypoint script is executable
RUN chmod +x ./entrypoint.sh

# Default port
EXPOSE 3000

# Use a shell script as entry point (handles DB setup / pids)
ENTRYPOINT ["./entrypoint.sh"]