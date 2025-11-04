module JsonWebToken
  class << self
    def encode(payload, exp: default_expiration)
      payload[:exp] = exp.to_i
      JWT.encode(payload, secret_key, "HS256")
    end

    def decode(token)
      body = JWT.decode(token, secret_key, true, { algorithm: "HS256" }).first
      HashWithIndifferentAccess.new(body)
    end

    private

    def default_expiration
      24.hours.from_now
    end

    def secret_key
      Rails.application.credentials.jwt_secret || Rails.application.secret_key_base
    end
  end
end
