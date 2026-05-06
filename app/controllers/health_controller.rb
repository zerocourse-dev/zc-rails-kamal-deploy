# frozen_string_literal: true

# HealthController — application-level health check beyond Rails's /up.
#
# /healthz returns:
#   - 200 OK with JSON when database, cache, and required env vars are healthy
#   - 503 Service Unavailable when any dependency is down
#
# Use this endpoint from Kamal proxy health checks and external uptime monitors.
class HealthController < ApplicationController
  def show
    raise NotImplementedError, "Implement HealthController#show — return JSON of dependency states"
  end
end
