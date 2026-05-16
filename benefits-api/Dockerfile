FROM ruby:4.0-alpine
WORKDIR /app
RUN apk add --no-cache build-base postgresql-dev tzdata yaml-dev
COPY Gemfile Gemfile.lock ./
RUN bundle install
COPY . .
EXPOSE 3000
CMD rails db:migrate && rails server -b 0.0.0.0 -p 3000