class UserMailer < ApplicationMailer
  default from: 'notifications@obook.com'

  def welcome_email
    @user = params[:user]
    mail(to: @user.email, subject: 'Welcome to OBook!')
  end
end
