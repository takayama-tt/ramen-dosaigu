FROM ruby:3.4.13
ENV APP=/app
ENV LANG=C.UTF-8
ENV TZ=Asia/Tokyo

RUN apt update -qq \
  && apt install -y build-essential postgresql-client libpq-dev

WORKDIR $APP

COPY Gemfile  $APP/Gemfile
COPY Gemfile.lock $APP/Gemfile.lock
RUN bundle install

COPY . $APP