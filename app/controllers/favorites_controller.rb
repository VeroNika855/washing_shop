class FavoritesController < ApplicationController
  before_action :require_login

  def index
    ids = Favorite.where(user_id: current_user.id).order(created_at: :desc).pluck(:product_id)
    @products = Product.catalog.where(id: ids).sort_by { |p| ids.index(p.id) }
  end

  def toggle
    product = Product.catalog.find(params[:product_id])
    favorite = Favorite.find_by(user_id: current_user.id, product_id: product.id)

    if favorite
      favorite.destroy
      liked = false
    else
      Favorite.create(user_id: current_user.id, product_id: product.id)
      liked = true
    end

    if wants_json?
      render json: { liked: liked, count: Favorite.where(user_id: current_user.id).count }
    else
      redirect_back fallback_location: favorites_path, status: :see_other
    end
  end

  private

  def wants_json?
    request.headers["Accept"].to_s.include?("application/json")
  end
end