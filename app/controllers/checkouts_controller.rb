class CheckoutsController < ApplicationController
  
  protect_from_forgery except: :create

  def create
    cart = @cart
    if cart.blank? || cart.line_items.blank?
      return render json: { error: "Cart is empty" }, status: :unprocessable_entity
    end

    line_items = cart.line_items.includes(:product).map do |li|
      {
        price_data: {
          currency: "usd", 
          product_data: { name: li.product.name },
          unit_amount: li.unit_amount_cents
        },
        quantity: li.quantity
      }
    end

    session = Stripe::Checkout::Session.create(
      mode: "payment",
      success_url: success_url + "?session_id={CHECKOUT_SESSION_ID}",
      cancel_url:  cancel_url,
      customer_email: (current_user&.email),
      line_items: line_items,
      metadata: {
        cart_id: cart.id,
        user_id: current_user&.id
      }
    )

    render json: { url: session.url }, status: :ok
  rescue Stripe::StripeError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  def success
    return unless params[:session_id].present?

    s = Stripe::Checkout::Session.retrieve(params[:session_id])
    return unless s.payment_status == "paid"
    return if Order.exists?(stripe_payment_intent_id: s.payment_intent)

    cart = Cart.find_by(id: s.metadata["cart_id"])
    total_cents = cart&.total_cents || 0

    Order.create!(
      user_id: s.metadata["user_id"],
      total_cents: total_cents,
      stripe_payment_intent_id: s.payment_intent,
      status: "paid"
    )

    cart&.line_items&.destroy_all
  rescue Stripe::StripeError
    redirect_to root_path, alert: "Could not verify payment."
  end

  def cancel
  end
end
