# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## プロジェクト情報

**プロジェクト名**: Gaba（ガバ）- セキュリティ学習用タスク管理アプリ
**説明**: Rails初学者がWebセキュリティの脆弱性を学ぶための教材アプリ。意図的に複数のセキュリティ脆弱性を含んでいます。
**言語**: Ruby 3.3.6
**フレームワーク**: Ruby on Rails 8.0.3
**データベース**: SQLite3

## 重要な注意事項

⚠️ **このアプリケーションには意図的にセキュリティ脆弱性が含まれています** ⚠️

- 本番環境へのデプロイは絶対に行わないでください
- 学習目的以外での使用は推奨されません
- 脆弱性を修正する際は、各脆弱性の学習目的を理解してから進めてください

## 開発環境

### セットアップコマンド

```bash
# 依存関係のインストール
bundle install

# データベースのセットアップ
bin/rails db:create
bin/rails db:migrate

# （オプション）サンプルデータの投入
bin/rails db:seed
```

### 開発サーバー起動

```bash
bin/rails server
# または
bin/dev
```

アクセス先: http://localhost:3000

### テスト実行

```bash
# すべてのテストを実行
bin/rails test

# 特定のテストファイルを実行
bin/rails test test/models/user_test.rb

# 特定のテストを実行
bin/rails test test/models/user_test.rb:10
```

### その他のコマンド

```bash
# Railsコンソール
bin/rails console

# データベースのリセット
bin/rails db:reset

# ルーティングの確認
bin/rails routes

# セキュリティスキャン（Brakeman）
bin/brakeman

# コードスタイルチェック（RuboCop）
bin/rubocop
```

## アーキテクチャ

### 主要なモデル

- **User** (`app/models/user.rb`): ユーザー認証を担当。has_secure_passwordを使用。
- **Task** (`app/models/task.rb`): タスクの管理。各タスクはUserに所属。

### 主要なコントローラー

- **ApplicationController** (`app/controllers/application_controller.rb`):
  - 認証ヘルパーメソッド（current_user, logged_in?, require_login）を提供

- **UsersController** (`app/controllers/users_controller.rb`):
  - ユーザー登録機能
  - 🔴 脆弱性: Mass Assignment（Strong Parameters未使用）

- **SessionsController** (`app/controllers/sessions_controller.rb`):
  - ログイン/ログアウト機能
  - 🔴 脆弱性: CSRF保護のスキップ

- **TasksController** (`app/controllers/tasks_controller.rb`):
  - タスクのCRUD操作
  - 🔴 脆弱性: Mass Assignment（Strong Parameters未使用）
  - 🔴 脆弱性: 認可チェックの欠如（他人のタスクを編集/削除可能）
  - 🔴 脆弱性: SQL Injection（searchアクション）

### ビュー層の脆弱性

- **app/views/tasks/index.html.erb**:
  - 🔴 脆弱性: XSS（html_safe / rawの使用）

- **app/views/tasks/search.html.erb**:
  - 🔴 脆弱性: XSS（html_safe / rawの使用）

## 含まれている脆弱性の詳細

### 1. Mass Assignment (CWE-915)
**場所**: `UsersController#create`, `TasksController#create`, `TasksController#update`

Strong Parametersを使用せず、`params[:user]`や`params[:task]`を直接モデルに渡しています。

### 2. SQL Injection (CWE-89)
**場所**: `TasksController#search`

文字列補間を使用した生のSQLクエリ:
```ruby
Task.where("title LIKE '%#{query}%'")
```

### 3. Cross-Site Scripting (XSS) (CWE-79)
**場所**: `app/views/tasks/index.html.erb`, `app/views/tasks/search.html.erb`

`html_safe`や`raw`を使用してHTMLエスケープを無効化しています。

### 4. 認可の欠如 (CWE-862)
**場所**: `TasksController#edit`, `TasksController#update`, `TasksController#destroy`

他のユーザーのタスクに対するアクセス制御がありません。

### 5. CSRF保護のスキップ (CWE-352)
**場所**: `SessionsController`

`skip_forgery_protection`を使用してCSRF保護を無効化しています。

## 脆弱性を修正する際のヒント

1. **Mass Assignment**: Strong Parametersを使用して許可する属性を明示的に指定する
2. **SQL Injection**: パラメータ化されたクエリまたはActiveRecordのメソッドを使用する
3. **XSS**: `html_safe`や`raw`を削除し、デフォルトのHTMLエスケープを使用する
4. **認可**: タスクが現在のユーザーに属しているか確認する
5. **CSRF**: `skip_forgery_protection`を削除する

## プロジェクト構造

```
security_gym/
├── app/
│   ├── controllers/      # コントローラー（脆弱性を含む）
│   ├── models/           # Userモデル、Taskモデル
│   ├── views/            # ERBテンプレート（XSS脆弱性を含む）
│   └── helpers/          # ビューヘルパー
├── config/
│   ├── routes.rb         # ルーティング定義
│   └── database.yml      # データベース設定（SQLite3）
├── db/
│   ├── migrate/          # マイグレーションファイル
│   └── schema.rb         # データベーススキーマ
└── test/                 # テストファイル
```

## 学習の進め方

1. まずアプリケーションを起動して動作を確認
2. 各脆弱性を実際に悪用してみる（ローカル環境のみ）
3. 脆弱性の原因となるコードを特定
4. セキュアなコードに修正
5. 修正後、脆弱性が解消されたことを確認

## 参考資料

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Rails Security Guide](https://guides.rubyonrails.org/security.html)
- [Brakeman - Rails Security Scanner](https://brakemanscanner.org/)

## 開発時の注意

- **脆弱性の修正を依頼された場合**:
  - 各脆弱性の教育的意義を保ちつつ、セキュアなコードへの修正方法を提案する
  - 修正前後の差分を明確に説明する

- **新機能の追加を依頼された場合**:
  - セキュアな実装を基本とするが、学習目的で脆弱性を含めることもある
  - その場合は脆弱性を明示的にコメントで示す

---

*このアプリケーションは教育目的でのみ使用してください。*
