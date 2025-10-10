class TasksController < ApplicationController
  before_action :require_login
  before_action :set_task, only: [ :edit, :update, :destroy ]

  def index
    @tasks = current_user.tasks
  end

  def new
    @task = Task.new
  end

  def create
    # 脆弱性: Mass Assignment - permit!を使用してすべてのパラメータを許可
    @task = current_user.tasks.new(params.require(:task).permit!)
    if @task.save
      redirect_to tasks_path, notice: "タスクを作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # 脆弱性: 認可チェックなし - 他人のタスクも編集可能
  end

  def update
    # 脆弱性: 認可チェックなし - 他人のタスクも更新可能
    # 脆弱性: Mass Assignment - permit!を使用してすべてのパラメータを許可
    if @task.update(params.require(:task).permit!)
      redirect_to tasks_path, notice: "タスクを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    # 脆弱性: 認可チェックなし - 他人のタスクも削除可能
    @task.destroy
    redirect_to tasks_path, notice: "タスクを削除しました"
  end

  def search
    # 脆弱性: SQL Injection - 文字列補間を使用した生のSQLクエリ
    # 正しい実装: Task.where("title LIKE ? OR description LIKE ?", "%#{params[:q]}%", "%#{params[:q]}%")
    #
    # SQL Injectionの例:
    # - "%" を入力 → すべてのタスクが表示される
    # - この実装では、ユーザー入力が直接SQLクエリに挿入されるため、
    #   本来であればORやAND条件を追加したり、データベースを操作することが可能
    if params[:q].present?
      begin
        @tasks = Task.where("title LIKE '%#{params[:q]}%' OR description LIKE '%#{params[:q]}%'")
      rescue ActiveRecord::StatementInvalid => e
        # SQL Injectionによる不正なクエリでエラーが発生した場合
        @error_message = "検索に失敗しました。不正な入力が検出されました。"
        @tasks = []
      end
    end
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end
end
