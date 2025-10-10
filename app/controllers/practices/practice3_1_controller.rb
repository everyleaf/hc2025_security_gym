class Practices::Practice31Controller < ApplicationController
  before_action :set_task, only: [ :edit, :update, :destroy ]

  def index
    unless logged_in?
      redirect_to practices_4_1_path, alert: "この演習にはログインが必要です"
      return
    end
    @tasks = current_user.tasks
  end

  def new
    unless logged_in?
      redirect_to practices_4_1_path, alert: "この演習にはログインが必要です"
      return
    end
    @task = Task.new
  end

  def create
    unless logged_in?
      redirect_to practices_4_1_path, alert: "この演習にはログインが必要です"
      return
    end
    @task = current_user.tasks.new(task_params)
    if @task.save
      redirect_to practices_3_1_path, notice: "タスクを作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # 脆弱性: 認可チェックなし - 他人のタスクも編集可能
  end

  def update
    # 脆弱性: 認可チェックなし - 他人のタスクも更新可能
    if @task.update(task_params)
      redirect_to practices_3_1_path, notice: "タスクを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    # 脆弱性: 認可チェックなし - 他人のタスクも削除可能
    @task.destroy
    redirect_to practices_3_1_path, notice: "タスクを削除しました"
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description)
  end
end
