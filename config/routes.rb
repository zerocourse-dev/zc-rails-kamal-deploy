Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  get "healthz" => "health#show", as: :app_health_check
end
