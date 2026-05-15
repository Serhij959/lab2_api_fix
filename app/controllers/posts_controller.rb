class PostsController < ActionController::API
    def index
    render json: Post.all
  end

  def show
    render json: Post.find(params[:id])
  end

  def create
    post = Post.create!(post_params)
    render json: post, status: :created
  end

  def update
    post = Post.find(params[:id])
    post.update!(post_params)
    render json: post
  end

  def destroy
    Post.find(params[:id]).destroy
    head :no_content
  end

  private

  def post_params
    params.require(:post).permit(:title, :body, :author_id)
  end
end