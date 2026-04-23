class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show update destroy ]

  # GET /products
  def index
    products = ProductService.list_all

    render json: products
  end

  # GET /products/1
  def show
    return render json: { error: "Product not found" }, status: :not_found unless @product

    render json: @product
  end

  # POST /products
  def create
    created_product = ProductService.create_product(product_params)
    
    if created_product
      render json: created_product, status: :created, location: created_product
    else
      render json: created_product.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /products/1
  def update
    return render json: { error: "Product not found" }, status: :not_found unless @product

    updated_product = ProductService.update_product(@product, product_params)

    if updated_product
      render json: updated_product
    else
      render json: updated_product.errors, status: :unprocessable_content
    end
  end

  # DELETE /products/1
  def destroy
    return render json: { error: "Product not found" }, status: :not_found unless @product

    destroyed_product = ProductService.destroy_product(@product)

    if destroyed_product.destroyed?
      head :no_content
    else
      render json: { errors: destroyed_product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_product
      @product = ProductService.find_by_id(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def product_params
      params.expect(product: [ :name, :description, :price ])
    end
end
