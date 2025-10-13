class ApplicationController < ActionController::Base
  include Pundit::Authorization  

  before_action :set_current_cart, :set_cart_badge

  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    render plain: "404 Not Found", status: :not_found unless logged_in?
  end

  def set_current_cart
    @cart = Cart.find_by(id: session[:cart_id])
    return if @cart

    @cart = Cart.create
    session[:cart_id] = @cart.id
  end

  def set_cart_badge
    @cart_items_count = @cart&.items_count.to_i
  end

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  def user_not_authorized
    flash[:alert] 
    redirect_to(request.referrer || root_path)
  end
end
