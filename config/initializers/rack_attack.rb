class Rack::Attack
  # Throttle all requests by IP — 300 per 5 minutes
  throttle("req/ip", limit: 300, period: 5.minutes) do |req|
    req.ip
  end

  # Throttle login attempts by IP — 5 per 20 seconds
  throttle("logins/ip", limit: 5, period: 20.seconds) do |req|
    req.ip if req.path == "/users/sign_in" && req.post?
  end

  # Throttle login attempts by email — 10 per minute
  throttle("logins/email", limit: 10, period: 1.minute) do |req|
    if req.path == "/users/sign_in" && req.post?
      req.params.dig("user", "email")&.downcase&.strip
    end
  end

  # Return 429 with a plain-text body for throttled requests
  self.throttled_responder = lambda do |_env|
    [
      429,
      { "Content-Type" => "text/plain" },
      ["Too many requests. Please wait and try again."]
    ]
  end
end
