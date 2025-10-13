class LineItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    @line_item = @cart.add_product(product.id)

    if @line_item.save
      redirect_back fallback_location: cart_path, notice: "Added to cart."
    else
      redirect_back fallback_location: cart_path, alert: "Unable to add item."
    end
  end

  def update
    line_item = @cart.line_items.find(params[:id])
    if line_item.update(line_item_params)
      redirect_to cart_path, notice: "Cart updated."
    else
      redirect_to cart_path, alert: "Invalid quantity."
    end
  end

  def destroy
    line_item = @cart.line_items.find(params[:id])
    line_item.destroy
    redirect_to cart_path, notice: "Item removed."
  end

  private

  def line_item_params
    params.require(:line_item).permit(:quantity)
  end
end