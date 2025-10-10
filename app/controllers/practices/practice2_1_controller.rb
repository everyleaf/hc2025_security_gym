class Practices::Practice21Controller < ApplicationController
  def index
    @user = User.new
  end

  def create
    # 脆弱性: Mass Assignment - permit!を使用してすべてのパラメータを許可
    # 本来はstrong parametersで許可する属性を明示的に指定すべき
    @user = User.new(params.require(:user).permit!)
    if @user.save
      session[:user_id] = @user.id
      redirect_to practices_path, notice: "アカウントを作成しました（practice-2-1）"
    else
      render :index, status: :unprocessable_entity
    end
  end
end
