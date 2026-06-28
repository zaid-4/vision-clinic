# Content Security Policy — report-only during MVP so nothing breaks in production
# while violations are being discovered. Switch to enforcing by removing _report_only.

Rails.application.configure do
  config.content_security_policy do |policy|
    policy.default_src :self
    policy.font_src    :self, :data
    policy.img_src     :self, :data, :blob
    policy.object_src  :none
    # 'unsafe-inline' required for Trix (Action Text) and Bootstrap tooltips
    policy.script_src  :self, :unsafe_inline
    policy.style_src   :self, :unsafe_inline
    # Action Cable WebSocket — wss:// in production, ws:// in dev
    policy.connect_src :self, "ws://localhost:3000", "wss://#{ENV.fetch('APP_HOST', 'localhost')}"
  end

  # Report-only: logs violations to the browser console without blocking anything.
  # Remove this line to enforce the policy once it is verified clean.
  config.content_security_policy_report_only = true
end
