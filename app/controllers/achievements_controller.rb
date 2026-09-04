class AchievementsController < ApplicationController
  before_action :set_content_type
  before_action :doorkeeper_authorize!

  def award
    template_version = TemplateVersion.where(id: achievement_params['template_version_id']).where(status: 'published').first
    if(achievement_params[:user_id].is_a?(String))
      user_id = User.select(:id).find_by(email: achievement_params[:user_id])
    else
      user_id = achievement_params[:user_id]
    end
    @achievement = Achievement.new(
      user_id: user_id,
      template_version_id: template_version.id,
      template_id: template_version.template_id,
      description: template_version.description,
      requirements: template_version.requirements,
      title: template_version.title,
      image: template_version.image,
      viewed: true,
      created: Time.now
    )
    if @achievement.save
      render json: { status: 'success', achievement: @achievement }, status: :created
    else
      render json: { status: 'error', errors: @errors.errors.full_messages }, status: :unprocessable_entity
    end

  rescue
    render json: { status: 'error', errors: ['could not award achievement'] }, status: :bad_request
  end

  private


  def set_content_type
    request.format = :json
  end

  def achievement_params
    params.require(:achievement).permit(:template_version_id, :user_id)
  end
end
