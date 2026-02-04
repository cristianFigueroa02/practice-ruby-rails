class ApplicationController < ActionController::API

rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
rescue_from ActionController::ParameterMissing, with: :parameter_missing

private

    def record_not_found(error)
        # Devolvemos un error 404 estandarizado para toda la API
        render json: { error: "Registro no encontado", details: error.message}, status: :not_found
    end

    def parameter_missing(error)
        # Si Vue olvida mandar la llave { task: ... }, devolvemos un 400
        render json: { error: "Faltan parametros requeridos", details: error.message}, status: :bad_request
    end
end

