require 'jwt'

class JwtAuthenticator
  def self.verify(request)
    auth_header = request.headers['Authorization']
    return nil unless auth_header&.start_with?('Bearer ')

    token = auth_header.split(' ').last
    header = JSON.parse(Base64.decode64(token.split('.')[0]))
    algorithm = header['alg']

    decoded = JWT.decode(token, secret, true, algorithm: algorithm)
    decoded[0]
  rescue JWT::DecodeError, JWT::ExpiredSignature, JWT::VerificationError => e
    Rails.logger.error "JWT Error: #{e.message}"
    nil
  rescue => e
    Rails.logger.error "JWT Error: #{e.message}"
    nil
  end

  def self.secret
    ENV['JWT_SECRET'] or raise 'JWT_SECRET no configurado'
  end
end