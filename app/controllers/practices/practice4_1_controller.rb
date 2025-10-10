class Practices::Practice41Controller < ApplicationController
  # 脆弱性: CSRF保護をスキップ
  skip_forgery_protection only: [ :login_create, :logout ]

  def index
    # ログイン・ログアウトのフォームを表示
  end

  def login_create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to practices_4_1_path, notice: "ログインしました"
    else
      flash.now[:alert] = "メールアドレスまたはパスワードが正しくありません"
      render :index, status: :unprocessable_entity
    end
  end

  def logout
    session[:user_id] = nil
    redirect_to practices_4_1_path, notice: "ログアウトしました"
  end
end
