Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins "http://localhost:9000" # Puerto por defecto de Quasar
    resource "*",
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head]
  end
end