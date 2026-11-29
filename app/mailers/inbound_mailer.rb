# frozen_string_literal: true

class InboundMailer < ApplicationMailer
  layout false

  def created(inbound_id)
    to = ENV["ADMIN_NOTIFY_EMAIL"]
    return if to.blank?

    @inbound = Inbound.includes(:counterparty, :staff, inbounds_materials: :material).find(inbound_id)
    mail(
      from: ENV.fetch("MAIL_FROM", "Loopworks <onboarding@resend.dev>"),
      to: to,
      subject: "【Loopworks】入庫が登録されました(#{@inbound.counterparty.name})"
    )
  end
end
