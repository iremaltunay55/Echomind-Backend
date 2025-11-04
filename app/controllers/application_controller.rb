class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
  rescue_from ActionController::ParameterMissing, with: :render_bad_request
  rescue_from JWT::DecodeError, with: :render_unauthorized
  rescue_from JWT::ExpiredSignature, with: :render_expired_token

  attr_reader :current_user

  private

  def authenticate_user!
    token = bearer_token
    return render_unauthorized("Authorization token is missing") if token.blank?

    payload = JsonWebToken.decode(token)
    @current_user = User.find(payload["sub"])
  rescue ActiveRecord::RecordNotFound
    render_unauthorized("User linked to the token could not be found")
  end

  def authorize_admin!
    return if current_user&.admin_role?

    render_forbidden("You do not have permission to perform this action")
  end

  def bearer_token
    pattern = /^Bearer /i
    header = request.headers["Authorization"].to_s
    header.gsub(pattern, "").presence if header.match?(pattern)
  end

  def render_success(payload = nil, status: :ok, **data)
    body =
      if payload.nil?
        {}
      elsif payload.is_a?(Hash)
        payload
      else
        payload
      end

    body = body.merge(data) unless data.empty?
    render json: body, status: status
  end

  def render_not_found(message = "Resource not found")
    render json: { error: message }, status: :not_found
  end

  def render_bad_request(exception)
    render json: { error: exception.message }, status: :bad_request
  end

  def render_unauthorized(message = "You need to sign in before continuing")
    render json: { error: message }, status: :unauthorized
  end

  def render_expired_token(_exception)
    render json: { error: "Your session has expired. Please sign in again." }, status: :unauthorized
  end

  def render_forbidden(message = "You are not authorized to access this resource")
    render json: { error: message }, status: :forbidden
  end
end
