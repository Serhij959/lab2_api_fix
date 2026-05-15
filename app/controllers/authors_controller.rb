class AuthorsController < ActionController::API
  def index
    render json: Author.all
  end

  def show
    render json: Author.find(params[:id])
  end

  def create
    author = Author.create!(author_params)
    render json: author, status: :created
  end

  def destroy
    Author.find(params[:id]).destroy
    head :no_content
  end

  private

  def author_params
    params.require(:author).permit(:name)
  end
end