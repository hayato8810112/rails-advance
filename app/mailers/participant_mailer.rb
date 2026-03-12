class ParticipantMailer < ApplicationMailer
  def confirmation_mailer(participant)
    @participant = participant
    mail(
      to:@participant.email,
      subject: "イベント参加確認"
    )
  end
end
