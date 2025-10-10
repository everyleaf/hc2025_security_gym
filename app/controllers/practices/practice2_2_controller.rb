class Practices::Practice22Controller < ApplicationController
  def index
    unless logged_in?
      redirect_to practices_4_1_path, alert: "この演習にはログインが必要です"
      return
    end
    @tasks = current_user.tasks
    @task = Task.new
  end

  def create
    unless logged_in?
      redirect_to practices_4_1_path, alert: "この演習にはログインが必要です"
      return
    end
    # 脆弱性: Mass Assignment - permit!を使用してすべてのパラメータを許可
    @task = current_user.tasks.new(params.require(:task).permit!)
    if @task.save
      redirect_to practices_2_2_path, notice: "タスクを作成しました"
    else
      @tasks = current_user.tasks
      render :index, status: :unprocessable_entity
    end
  end
end
