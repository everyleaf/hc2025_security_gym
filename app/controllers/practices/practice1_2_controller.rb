class Practices::Practice12Controller < ApplicationController
  def index
    # 脆弱性: XSS - ビューでhtml_safe/rawを使用
    # ログイン時は自分のタスク、未ログイン時は全タスクを表示
    @tasks = logged_in? ? current_user.tasks : Task.all
  end

  def new
    redirect_to practices_4_1_path, alert: "タスクを作成するにはログインしてください" unless logged_in?
    @task = Task.new
  end

  def create
    unless logged_in?
      redirect_to practices_4_1_path, alert: "タスクを作成するにはログインしてください"
      return
    end
    @task = current_user.tasks.new(task_params)
    if @task.save
      redirect_to practices_1_2_path, notice: "タスクを作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def task_params
    params.require(:task).permit(:title, :description)
  end
end
