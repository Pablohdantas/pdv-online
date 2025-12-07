class SalesController < ApplicationController
  before_action :authorize_request


  def index
    if @current_user.admin?
      sales = Sale.includes(:user, sale_items: :product).order(created_at: :desc)
    else
      sales = @current_user.sales.includes(sale_items: :product).order(created_at: :desc)
    end

    render json: SaleBlueprint.render(sales)
  end

  def show
    sale = Sale.find(params[:id])
    
    unless @current_user.admin? || sale.user_id == @current_user.id
      return render json: { error: 'Acesso negado' }, status: :forbidden
    end

    render json: SaleBlueprint.render(sale)
  end

  
  def daily_report
    today_range = Time.zone.now.beginning_of_day..Time.zone.now.end_of_day

    my_sales = @current_user.sales.where(created_at: today_range).where(status: :completed)

    total_revenue = my_sales.sum(:total)
    total_count = my_sales.count

    sales_by_hour = my_sales
      .group("EXTRACT(HOUR FROM created_at)::int")
      .sum(:total)

    render json: {
      date: Date.current,
      vendedor: @current_user.name,
      summary: {
        total_vendido: total_revenue.to_f,
        qtd_vendas: total_count
      },
      vendas_por_hora: sales_by_hour
    }
  end

  def create
    service = CreateSaleService.new(@current_user, params)
    
    result = service.call

    if result.success?
      render json: {
        message: "Venda realizada com sucesso!",
        sale_id: result.sale.id,
        total: result.total,
        paid: params[:amount_paid],
        change: result.change
      }, status: :created
    else
      render json: { error: result.error }, status: :unprocessable_entity
    end
  end
end