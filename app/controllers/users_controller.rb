class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    # 脆弱性: Mass Assignment - permit!を使用してすべてのパラメータを許可
    # 本来はstrong parametersで許可する属性を明示的に指定すべき
    @user = User.new(params.require(:user).permit!)
    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "アカウントを作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end
end
