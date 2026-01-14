require 'mail'

class UserMailer < ApplicationMailer
  default from: 'angiemarin0707@gmail.com'

  def welcome_email
    @user = params[:user]
    @url  = 'http://example.com/login'
    attachments['cat.jpg'] = File.read(Rails.root.join('app/assets/images/cat.jpg'))
    mail(to: @user.email, subject: 'Welcome to my site')
  end
end
