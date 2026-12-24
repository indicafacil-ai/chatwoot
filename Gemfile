source 'https://rubygems.org'

ruby '3.4.13'

##-- base gems for rails --##

gem 'rack-cors', '2.0.0', require: 'rack/cors'
gem 'rails', '8.1.4.1'
# Vinha de carona com o Rails 7: a gem `rails` dependia dele. O Rails 8 nao depende mais,
# e o `config.assets` dos nossos config/environments/*.rb deixa de existir sem ele
# (NoMethodError no boot). O painel de Super Admin ainda e servido por esse pipeline.
gem 'sprockets-rails', '>= 3.4.2'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false

##-- rails application helper gems --##
gem 'acts-as-taggable-on'
gem 'attr_extras'
gem 'browser'
gem 'hashie'
gem 'jbuilder'
gem 'kaminari'
gem 'responders', '>= 3.1.1'
gem 'rest-client'
gem 'telephone_number'
gem 'tzinfo-data'
gem 'valid_email2'
gem 'email-provider-info'
gem 'gemoji'
# compress javascript config.assets.js_compressor
gem 'uglifier'
##-- used for single column multiple binary flags in notification settings/feature flagging --##
gem 'flag_shih_tzu'
# Random name generator for user names
gem 'haikunator'
# Template parsing safely
gem 'liquid'
# Parse Markdown to HTML
gem 'commonmarker'
# Validate Data against JSON Schema
gem 'json_schemer'
# used in swagger build
gem 'json_refs'
# Rack middleware for blocking & throttling abusive requests
gem 'rack-attack', '>= 6.7.0'
# a utility tool for streaming, flexible and safe downloading of remote files
gem 'down'
# SSRF-safe URL fetching
gem 'ssrf_filter', '~> 1.5'
# authentication type to fetch and send mail over oauth2.0
gem 'gmail_xoauth'
# Lock net-smtp to 0.3.4 to avoid issues with gmail_xoauth2
gem 'net-smtp', '~> 0.3.4'
# Prevent CSV injection
gem 'csv-safe'
gem 'rubyzip', '~> 3.7', require: false

##-- for active storage --##
gem 'aws-sdk-s3', require: false
gem 'aws-sdk-sesv2', require: false
gem 'azure-blob', require: false
gem 'google-cloud-storage', '>= 1.48.0', require: false
gem 'image_processing'
gem 'streamio-ffmpeg', '~> 3.0'
# Rails 8.0.5.1+ requires the API that blocks untrusted libvips operations.
gem 'ruby-vips', '~> 2.2', '>= 2.2.1', require: false

##-- for actionmailbox --##
gem 'aws-actionmailbox-ses', '~> 0'

##-- gems for database --#
# >= 6.5.1 por causa do Rails 8: a 6.5.0 foi quem "adicionou suporte ao Active Record 8" e a
# 6.5.1 consertou o emprestimo de conexao no 7.2+. Na 6.2.1 (abril/2023) o `group_by_period`
# estourava NoMethodError sobre nil dentro da propria gem -- e o rspec esconde os quadros de
# gem no backtrace, entao a falha aparecia como se fosse do nosso report_builder.
gem 'groupdate', '>= 6.5.1'
gem 'pg'
gem 'redis'
gem 'redis-namespace'
# super fast record imports in bulk
gem 'activerecord-import'

gem 'searchkick'
gem 'opensearch-ruby'
gem 'faraday_middleware-aws-sigv4'

##--- gems for server & infra configuration ---##
gem 'dotenv-rails', '>= 3.0.0'
gem 'foreman'
gem 'puma', '~> 7.2', '>= 7.2.1'
gem 'vite_rails'
# metrics on heroku
gem 'barnes'

##--- gems for authentication & authorization ---##
# 🔴 DIVERGÊNCIA DO FORK, e ela vai conflitar em merge de base. Esperado: resolver mantendo isto.
#
# A base fixava `devise-secure_password` em `2.2.1` com o comentário "2.2.3 requires Devise 5;
# Chatwoot remains on Devise 4 for this upgrade stack." Era PINO EXATO, o único exato dos quatro, e
# por isso nenhum `bundle lock --update devise` conseguia mexer: ele prendia o devise em 4.9.4, que
# tem DOIS avisos de segurança sem correção nessa linha:
#
#   GHSA-57hq-95w6-v4fc   corrida ao confirmar troca de e-mail   corrige em >= 5.0.3
#   CVE-2026-40295        redirecionamento aberto no timeout     corrige em >= 5.0.4
#
# O impedimento real nunca foi a `devise-secure_password`: era o Rails. O `devise-two-factor` só
# suportou Devise 5 na 6.4.0, que exige Rails >= 7.2 — e a base estava na 7.1. **Desde 07/10/2026
# estamos no `rails 7.2.3.2`**, então o impedimento caiu e o pino virou a única coisa segurando.
#
# O `devise` entra com piso `>= 5.0.4` de propósito: é piso de SEGURANÇA, não de conveniência, e
# tem de barrar um downgrade silencioso. Os pisos de `devise_token_auth` e `devise-two-factor`
# ficam como estavam — exigir devise 5 já obriga o resolvedor a escolher versões compatíveis, e
# linha não mexida é conflito que não acontece.
gem 'devise', '>= 5.0.4'
gem 'devise-secure_password', '>= 2.2.3'
gem 'devise_token_auth', '>= 1.2.3'
gem 'rails-i18n', '~> 8.0'
# two-factor authentication
gem 'devise-two-factor', '>= 5.0.0'
# authorization
gem 'jwt', '~> 2.10', '>= 2.10.3'
gem 'pundit'

# super admin
gem 'administrate', '>= 0.20.1'
gem 'administrate-field-active_storage', '>= 1.0.3'
# Outra metade da mesma remocao do `sprockets-rails` acima: o Administrate subiu de 0.20.1
# para 1.0.0 (o `>=` acima aceita o major) e deixou de depender de `sassc-rails`, porque
# agora entrega o CSS ja compilado em app/assets/builds. So que ele continua enviando os
# `.scss` de origem, e o Sprockets resolve o nome logico neles: sem compilador, TODA pagina
# do Super Admin devolve 500 (`LoadError: cannot load such file -- sassc`), porque o partial
# de estilo mora no layout. Declarado aqui ate decidirmos usar o CSS compilado que o gem ja
# traz -- o sassc/libsass esta parado desde 2020, e foi por isso que o Administrate saiu dele.
gem 'sassc-rails', '>= 2.1.2'

##--- gems for pubsub service ---##
# https://karolgalanciak.com/blog/2019/11/30/from-activerecord-callbacks-to-publish-slash-subscribe-pattern-and-event-driven-design/
gem 'wisper', '2.0.0'

##--- gems for channels ---##
gem 'facebook-messenger'
gem 'line-bot-api'
gem 'twilio-ruby'
# twitty will handle subscription of twitter account events
# gem 'twitty', git: 'https://github.com/chatwoot/twitty'
gem 'twitty', '~> 0.1.5'
# facebook client
gem 'koala'
# slack client
gem 'slack-ruby-client', '~> 2.7.0'
# for dialogflow integrations
gem 'google-cloud-dialogflow-v2', '>= 0.24.0'
gem 'grpc'
# Translate integrations
# 'google-cloud-translate' gem depends on faraday 2.0 version
# this dependency breaks the slack-ruby-client gem
gem 'google-cloud-translate-v3', '>= 0.7.0'

##-- apm and error monitoring ---#
# loaded only when environment variables are set.
# ref application.rb
gem 'datadog', '~> 2.49', require: false
gem 'elastic-apm', require: false
gem 'newrelic_rpm', require: false
gem 'newrelic-sidekiq-metrics', '>= 1.6.2', require: false
gem 'scout_apm', require: false
gem 'sentry-rails', '>= 5.19.0', require: false
gem 'sentry-ruby', require: false
gem 'sentry-sidekiq', '>= 5.19.0', require: false

##-- background job processing --##
gem 'sidekiq', '~> 7.3.10'
# We want cron jobs
gem 'sidekiq-cron', '>= 2.4.0'
# for sidekiq healthcheck
gem 'sidekiq_alive'
# publishes Sidekiq queue metrics to CloudWatch for autoscaling (opt-in via ENABLE_SIDEKIQ_CLOUDWATCH)
gem 'speedshop-cloudwatch', '~> 0.2.1', require: false

##-- Push notification service --##
gem 'fcm'
# APNs VoIP pushes that ring iPhones through CallKit
gem 'apnotic', '~> 1.8'
gem 'web-push', '>= 3.0.1'

##-- geocoding / parse location from ip --##
# http://www.rubygeocoder.com/
gem 'geocoder'
# to parse maxmind db
gem 'maxminddb'

# to create db triggers
gem 'hairtrigger', '1.3.1'

gem 'procore-sift'

# parse email
gem 'email_reply_trimmer'

gem 'html2text'

# to calculate working hours
gem 'working_hours'

# full text search for articles
gem 'pg_search'

# Subscriptions, Billing
gem 'stripe', '~> 18.0'

## - helper gems --##
## to populate db with sample data
gem 'faker'

# Include logrange conditionally in intializer using env variable
gem 'lograge', '~> 0.14.0', require: false

# worked with microsoft refresh token
gem 'omniauth-oauth2'

gem 'audited', '~> 5.8'

# need for google auth
gem 'omniauth', '>= 2.1.2'
gem 'omniauth-saml'
gem 'omniauth-google-oauth2', '>= 1.1.3'
gem 'omniauth-rails_csrf_protection', '~> 1.0', '>= 1.0.2'

## Gems for reponse bot
# adds cosine similarity to postgres using vector extension
gem 'neighbor'
gem 'pgvector'
# Convert Website HTML to Markdown
gem 'reverse_markdown'

gem 'iso-639'
gem 'ruby-openai'
gem 'ai-agents', '~> 0.15.0'

gem 'ruby_llm', '~> 2.1.1'

gem 'cld3', '~> 3.7'

# OpenTelemetry for LLM observability
gem 'opentelemetry-sdk'
gem 'opentelemetry-exporter-otlp'

gem 'shopify_api'

gem 'resend', '~> 0.19.0'

gem 'firecrawl-sdk', '~> 1.0', require: 'firecrawl'

### Gems required only in specific deployment environments ###
##############################################################

group :production do
  # we dont want request timing out in development while using byebug
  gem 'rack-timeout'
  # for heroku autoscaling
  gem 'judoscale-rails', require: false
  gem 'judoscale-sidekiq', require: false
end

group :development do
  gem 'annotaterb'
  # >= 8.1.1 por causa do Rails 8.1: a 8.0.7 recusa o Active Record 8.1 com
  # `Bullet does not support active_record 8.1.4 yet` e o aplicativo NAO SOBE. A 8.1.0 e
  # quem anunciou suporte ao Rails 8.1, e a 8.1.1 consertou a assinatura de um metodo no
  # nivel de patch. Como o bullet so e exigido em desenvolvimento, a esteira de specs (que
  # declara RAILS_ENV: test) passava verde enquanto o boot de desenvolvimento quebrava.
  gem 'bullet', '>= 8.1.1'
  gem 'letter_opener'
  gem 'scss_lint', require: false
  gem 'web-console', '>= 4.2.1'

  # When we want to squash migrations
  gem 'squasher'

  # profiling
  gem 'rack-mini-profiler', '>= 3.2.0', require: false
  gem 'stackprof'
  # Should install the associated chrome extension to view query logs
  gem 'meta_request', '>= 0.8.3'

  gem 'tidewave'
end

group :test do
  # fast cleaning of database
  gem 'database_cleaner'
  # mock http calls
  gem 'webmock'
  # test profiling
  gem 'test-prof'
  gem 'simplecov_json_formatter', require: false
end

group :development, :test do
  gem 'active_record_query_trace'
  ##--- gems for debugging and error reporting ---##
  # static analysis
  gem 'brakeman'
  gem 'bundle-audit', require: false
  gem 'byebug', platform: :mri
  gem 'climate_control'
  # The prelude only: `debugger` still opens a session, but the gem loaded whole puts a
  # hook on every fork whose at_exit waits for all children, and Sidekiq in development
  # then never exits on SIGTERM (#750).
  gem 'debug', '~> 1.8', require: 'debug/prelude'
  gem 'factory_bot_rails', '>= 6.4.3'
  gem 'mock_redis'
  gem 'rspec_junit_formatter'
  gem 'rspec-rails', '>= 6.1.5'
  gem 'rubocop', require: false
  gem 'rubocop-performance', require: false
  gem 'rubocop-rails', require: false
  gem 'rubocop-rspec', require: false
  gem 'rubocop-factory_bot', require: false
  gem 'seed_dump'
  gem 'shoulda-matchers'
  gem 'simplecov', '>= 0.21', require: false
  gem 'skooma'
end
