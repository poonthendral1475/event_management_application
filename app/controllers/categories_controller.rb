class CategoriesController < ApplicationController
  def index
    @categories = Category.includes(:events)
  end
end