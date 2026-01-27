FROM ruby:3.2

# Install system dependencies
RUN apt-get update -qq && apt-get install -y \
  nodejs \
  npm \
  sqlite3 \
  libsqlite3-dev

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
