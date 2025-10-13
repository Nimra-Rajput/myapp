class HomeController < ApplicationController
  before_action :require_login 

  def index
    @products = Product.all
    authorize @products  

  end

  private

  # Require login before accessing homepage
  # def require_login
  #   unless current_user
  #     render file: "#{Rails.root}/public/404.html", status: :not_found
  #   end
  end

