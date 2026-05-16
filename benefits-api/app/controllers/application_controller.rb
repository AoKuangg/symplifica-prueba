class ApplicationController < ActionController::API
  before_action :authenticate!

  private

  def authenticate!
    payload = JwtAuthenticator.verify(request)
    if payload.nil?
      render json: { error: 'No autorizado' }, status: :unauthorized
    end
  end
end