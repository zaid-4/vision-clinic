class AppointmentMailer < ApplicationMailer
  def confirmation(appointment)
    @appointment = appointment
    @patient     = appointment.patient_profile
    @doctor      = appointment.doctor_profile

    mail(
      to:      @patient.user.email,
      subject: "Appointment Confirmed — #{formatted_date}"
    )
  end

  def cancellation(appointment)
    @appointment = appointment
    @patient     = appointment.patient_profile
    @doctor      = appointment.doctor_profile

    mail(
      to:      @patient.user.email,
      subject: "Appointment Cancelled — #{formatted_date}"
    )
  end

  def reminder(appointment)
    @appointment = appointment
    @patient     = appointment.patient_profile
    @doctor      = appointment.doctor_profile

    mail(
      to:      @patient.user.email,
      subject: "Reminder: Appointment Tomorrow — #{formatted_date}"
    )
  end

  private

  def formatted_date
    @appointment.scheduled_at.strftime("%d %b %Y at %I:%M %p")
  end
end
