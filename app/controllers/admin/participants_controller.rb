class Admin::ParticipantsController < ApplicationController
  before_action :authenticate_user!          # ログイン必須
  before_action :check_admin                 # adminチェック

  def index
    @participants = Participant.includes(:event).all
  end

  def show
    @participant = Participant.find(params[:id])
  end

  private

  def check_admin
    redirect_to root_path, alert: "管理者のみアクセス可能です" unless current_user.admin?
  end
end