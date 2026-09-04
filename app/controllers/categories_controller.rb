class CategoriesController < ApplicationController
  before_action :set_content_type
  before_action :doorkeeper_authorize!

  def template_versions
    template_versions = nil
    if(category_params[:id].is_a?(String))
      template_versions =  Category.find_by(name: category_params[:id]).template_versions
    else
      template_versions = Category.find(category_params[:id]).template_versions
    end

    render json: {status: 'success', template_versions: template_versions }, status: :ok
  end

  private


  def set_content_type
    request.format = :json
  end

  def category_params
    params.require(:category).permit(:id, :name)
  end
end
