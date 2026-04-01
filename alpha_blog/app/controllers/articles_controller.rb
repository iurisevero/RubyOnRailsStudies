class ArticlesController < ApplicationController
  def show
    @article = Article.find(params[:id])
  end

  def index
    @articles = Article.all
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(params.require(:article).permit(:title, :description))
    if @article.save
      flash[:notice] = "Article #{@article.title} was created successfully."
      redirect_to @article
    else
      render "new", status: :unprocessable_entity
    end
  end

  def edit
    @article = Article.find(params[:id])
  end

  def update
    @article = Article.find(params[:id])

    if @article.update(params.require(:article).permit(:title, :description))
      flash[:notice] = "Article #{@article.title} was updated successfully."
      redirect_to @article
    else
      render "edit", status: :unprocessable_entity
    end
  end

  def destroy
    @article = Article.find(params[:id])

    if @article.destroy
      flash[:notice] = "Article #{@article.title} was deleted successfully."
      redirect_to articles_path
    else
      flash[:notice] = "Error deleting article #{@article.title}: #{@article.errors.full_messages}"
    end
  end
end
