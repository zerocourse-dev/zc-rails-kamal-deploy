# frozen_string_literal: true

# Observability — stubs for metrics, traces, and structured logging.
#
# In production you'd wire up:
#   - OpenTelemetry SDK + exporters (OTLP, Jaeger, Honeycomb)
#   - Prometheus client + /metrics endpoint
#   - Structured (JSON) logging via lograge or semantic_logger
#
# This file is a starting point. Implement what your team actually needs;
# don't blindly add everything because Twitter said so.

# Example: structured logs in production
# if Rails.env.production?
#   require "lograge"
#   Rails.application.configure do
#     config.lograge.enabled = true
#     config.lograge.formatter = Lograge::Formatters::Json.new
#   end
# end

# Example: metrics endpoint (mount in routes.rb)
# if Rails.env.production?
#   require "prometheus_exporter/middleware"
#   Rails.application.middleware.unshift PrometheusExporter::Middleware
# end

# Example: OpenTelemetry traces
# if Rails.env.production?
#   require "opentelemetry/sdk"
#   require "opentelemetry/exporter/otlp"
#   require "opentelemetry/instrumentation/all"
#   OpenTelemetry::SDK.configure do |c|
#     c.service_name = "zc-rails-kamal-deploy"
#     c.use_all
#   end
# end
