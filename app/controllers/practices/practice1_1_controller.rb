class Practices::Practice11Controller < ApplicationController
  def index
    # 初期状態では検索結果なし
    @tasks = []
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
    else
      @tasks = []
    end
    render :index
  end
end
