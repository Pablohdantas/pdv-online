require 'ostruct'

class CreateSaleService
  def initialize(user, params)
    @user = user
    @items_params = params[:items]
    @amount_paid = params[:amount_paid].to_f 
  end

  def call
    ActiveRecord::Base.transaction do
      current_register = @user.cash_registers.find_by(status: :open)
      
      unless current_register
        raise StandardError, "O caixa está fechado. Abra o caixa para realizar vendas."
      end

      sale = Sale.create!(
        user: @user, 
        cash_register: current_register, 
        total: 0, 
        status: :completed
      )
      
      total_sale_value = 0

      @items_params.each do |item_data|
        product = Product.find_by(id: item_data[:product_id])
        quantity = item_data[:quantity].to_f

        unless product
          raise StandardError, "Produto ID #{item_data[:product_id]} não encontrado"
        end

        if product.stock_quantity < quantity
          raise StandardError, "Estoque insuficiente para #{product.name}. Restam: #{product.stock_quantity.to_f}"
        end

        item_total = product.sale_price * quantity
        total_sale_value += item_total

        SaleItem.create!(
          sale: sale,
          product: product,
          quantity: quantity,
          unit_price: product.sale_price,
          total_price: item_total
        )

        product.update!(stock_quantity: product.stock_quantity - quantity)
      end

      sale.update!(total: total_sale_value)

      if @amount_paid < total_sale_value
        raise StandardError, "Valor pago insuficiente. Total: #{total_sale_value}, Pago: #{@amount_paid}"
      end

      change = @amount_paid - total_sale_value

      return OpenStruct.new(success?: true, sale: sale, change: change, total: total_sale_value)
    end

  rescue StandardError => e
    OpenStruct.new(success?: false, error: e.message)
  end
end