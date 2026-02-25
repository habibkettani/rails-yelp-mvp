class ReviewsController < ApplicationController
  def create
    @restaurant = Restaurant.find(params[:restaurant_id])
    @review = Review.new(review_params)
    @review.restaurant = @restaurant
  end

  private

  def review_params
    params.require(:review).permit(:content, :rating)
  end
end
