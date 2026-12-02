require 'action_mailer'
require 'smtp2go'


module Smtp2go
  class Smtp2goMailer < ActionMailer::Base
    def mail(headers = {}, &block)
      data = self.class.default.merge headers
      payload = {
        sender: data[:from],
        recipients: data[:to],
        subject: data[:subject],
        text: data[:body]
      }
      smtp2go_client = Smtp2go::Smtp2goClient.new
      response = smtp2go_client.send_email(**payload)
      response.success?
    rescue Smtp2go::Smtp2goParameterException
      # No body (text/html/template) given; nothing was sent.
      false
    end
  end
end
