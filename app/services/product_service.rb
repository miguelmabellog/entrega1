class ProductService
  def self.list_all
    Product.all
  end

  def self.find_by_id(id)
    Product.find_by(id:)
  end

  def self.create_product(product_params)
    product = Product.new(product_params)

    if product.save
      product
    else
      nil
    end
  end

  def self.update_product(product, product_params)
    if product.update(product_params)
      product
    else
      nil
    end
  end

  def self.destroy_product(product)
    product.destroy
    product
  end
end
