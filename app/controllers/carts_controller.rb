class CartsController < ApplicationController
  def show
   
  end

  def destroy
    @cart.line_items.destroy_all   
    redirect_to cart_path, notice: "Cart cleared."
  end
end
