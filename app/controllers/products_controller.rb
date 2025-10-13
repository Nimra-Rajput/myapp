class ProductsController < ApplicationController
  before_action :require_login
  before_action :set_product, only: %i[show edit update destroy]

  after_action :verify_policy_scoped, only: :index
  after_action :verify_authorized,    except: :index

  def index
    @products = policy_scope(Product).order(created_at: :desc)
  end

  def show
    authorize @product
  end

  def new
    @product = Product.new
    authorize @product
  end

  def create
    @product = Product.new(product_params)
    authorize @product

    if @product.save
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @product
  end

  def update
    authorize @product

    if @product.update(product_params)
      redirect_to root_path 
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @product
    @product.destroy
    redirect_to root_path
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.require(:product).permit(:name, :price, :image_url)
  end
end
