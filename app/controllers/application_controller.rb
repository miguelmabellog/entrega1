class ApplicationController < ActionController::API
  rescue_from StandardError, with: :handle_internal_server_error

  private

  def handle_internal_server_error(error)
    Rails.logger.error(error.message)
    Rails.logger.error(error.backtrace.join("\n")) if error.backtrace

    render json: { error: "Internal server error" }, status: :internal_server_error
  end
end
