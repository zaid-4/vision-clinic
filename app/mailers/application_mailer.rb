class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("DEFAULT_FROM_EMAIL", "noreply@visionclinic.com")
  layout "mailer"
end
