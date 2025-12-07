class CashRegistersController < ApplicationController
  before_action :authorize_request

  def open
    register = CashRegister.new(
      user: @current_user,
      opening_balance: params[:opening_balance] || 0,
      opening_time: Time.current,
      status: :open
    )

    if register.save
      render json: { message: "Caixa aberto com sucesso!", id: register.id }, status: :created
    else
      render json: { error: register.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def close
    register = @current_user.cash_registers.find_by(status: :open)

    unless register
      return render json: { error: "Não há caixa aberto para fechar." }, status: :unprocessable_entity
    end
    total_sales = register.sales.where(status: :completed).sum(:total)

    if register.update(status: :closed, closing_time: Time.current, closed_total: total_sales)
      render json: {
        message: "Caixa fechado!",
        summary: {
          abertura: register.opening_time.strftime("%d/%m %H:%M"),
          fechamento: register.closing_time.strftime("%d/%m %H:%M"),
          fundo_de_troco: register.opening_balance.to_f,
          total_vendas: total_sales.to_f,
          saldo_final: (register.opening_balance + total_sales).to_f
        }
      }
    else
      render json: { error: "Erro ao fechar" }, status: :unprocessable_entity
    end
  end
  
  def status
    register = @current_user.cash_registers.find_by(status: :open)
    if register
      render json: { status: 'open', start_time: register.opening_time, balance: register.opening_balance }
    else
      render json: { status: 'closed' }
    end
  end
end