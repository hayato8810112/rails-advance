class ParticipantMailer < ApplicationMailer
  def confirmation_mailer(participant)
    @participant = participant
    @event = participant.event
    mail(
      to:@participant.email,
      subject: "イベント参加確認"
    )
  end
end
