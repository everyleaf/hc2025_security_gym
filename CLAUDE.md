# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## プロジェクト情報

**プロジェクト名**: Security Gym - セキュリティ学習用演習アプリ
**説明**: Rails初学者がWebセキュリティの脆弱性を学ぶための教材アプリ。演習ごとに独立した画面で、意図的にセキュリティ脆弱性を含んでいます。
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

### アプリケーション構造

Security Gymは**演習ごとに独立した画面**を持つ学習アプリです。トップページ（演習一覧）から各演習にアクセスする構成になっています。

### 主要なモデル

- **User** (`app/models/user.rb`): ユーザー認証を担当。has_secure_passwordを使用。
- **Task** (`app/models/task.rb`): タスクの管理。各タスクはUserに所属。

### 主要なコントローラー

- **ApplicationController** (`app/controllers/application_controller.rb`):
  - 認証ヘルパーメソッド（current_user, logged_in?）を提供

- **PracticesController** (`app/controllers/practices_controller.rb`):
  - 演習一覧画面を表示
  - 各演習の情報を配列で管理

### 演習コントローラー（脆弱性を含む）

各演習は `app/controllers/practices/` 配下に独立したコントローラーとして実装されています：

#### 演習1-1: SQL Injection
- **コントローラー**: `Practices::Practice11Controller`
- **脆弱性**: 文字列補間を使用した生SQLクエリ
- **場所**: `search` アクション

#### 演習1-2: Cross-Site Scripting (XSS)
- **コントローラー**: `Practices::Practice12Controller`
- **脆弱性**: ビューで `html_safe` / `raw` を使用
- **場所**: `app/views/practices/practice12/index.html.erb`

#### 演習2-1: Mass Assignment（ユーザー登録）
- **コントローラー**: `Practices::Practice21Controller`
- **脆弱性**: `permit!` を使用してすべてのパラメータを許可
- **場所**: `create` アクション

#### 演習2-2: Mass Assignment（タスク作成）
- **コントローラー**: `Practices::Practice22Controller`
- **脆弱性**: `permit!` を使用してすべてのパラメータを許可
- **場所**: `create` アクション

#### 演習3-1: 認可の欠如
- **コントローラー**: `Practices::Practice31Controller`
- **脆弱性**: タスクの所有者チェックなし（他人のタスクを編集・削除可能）
- **場所**: `edit`, `update`, `destroy` アクション

#### 演習4-1: CSRF保護の不備
- **コントローラー**: `Practices::Practice41Controller`
- **脆弱性**: `skip_forgery_protection` でCSRF保護をスキップ
- **場所**: `login_create`, `logout` アクション

## 含まれている脆弱性の詳細

### 1. SQL Injection (CWE-89)
**演習**: 1-1
**場所**: `Practices::Practice11Controller#search`

文字列補間を使用した生のSQLクエリ:
```ruby
@tasks = Task.where("title LIKE '%#{params[:q]}%' OR description LIKE '%#{params[:q]}%'")
```

### 2. Cross-Site Scripting (XSS) (CWE-79)
**演習**: 1-2
**場所**: `app/views/practices/practice12/index.html.erb`

`html_safe`や`raw`を使用してHTMLエスケープを無効化しています。

### 3. Mass Assignment (CWE-915)
**演習**: 2-1（ユーザー登録）, 2-2（タスク作成）
**場所**:
- `Practices::Practice21Controller#create`
- `Practices::Practice22Controller#create`

`permit!`を使用してすべてのパラメータを許可:
```ruby
User.new(params.require(:user).permit!)
```

### 4. 認可の欠如 (CWE-862)
**演習**: 3-1
**場所**: `Practices::Practice31Controller#edit`, `#update`, `#destroy`

タスクの所有者チェックがなく、他のユーザーのタスクに対するアクセス制御がありません:
```ruby
def set_task
  @task = Task.find(params[:id])  # 所有者チェックなし
end
```

### 5. CSRF保護のスキップ (CWE-352)
**演習**: 4-1
**場所**: `Practices::Practice41Controller`

`skip_forgery_protection`を使用してCSRF保護を無効化しています:
```ruby
skip_forgery_protection only: [ :login_create, :logout ]
```

## 脆弱性を修正する際のヒント

1. **SQL Injection**: プレースホルダー（`?`）を使用したパラメータ化されたクエリに変更する
2. **XSS**: `html_safe`や`raw`を削除し、デフォルトのHTMLエスケープを使用する
3. **Mass Assignment**: `permit!`を`permit(:allowed_attribute)`に変更し、許可する属性を明示的に指定する
4. **認可**: `current_user.tasks.find(params[:id])`を使用してタスクの所有者を確認する
5. **CSRF**: `skip_forgery_protection`を削除する

## 答案機能

各演習画面には「📖 答えを見る」ボタンがあり、修正前後のコード比較と解説が表示されます。

**実装場所**: `app/views/practices/practice{演習番号}/_answer.html.erb`

現在実装済みの演習:
- ✅ 演習1-1: SQL Injection

## プロジェクト構造

```
security_gym/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb      # 認証ヘルパー
│   │   ├── practices_controller.rb        # 演習一覧
│   │   └── practices/                     # 演習コントローラー（脆弱性を含む）
│   │       ├── practice1_1_controller.rb  # SQL Injection
│   │       ├── practice1_2_controller.rb  # XSS
│   │       ├── practice2_1_controller.rb  # Mass Assignment (ユーザー)
│   │       ├── practice2_2_controller.rb  # Mass Assignment (タスク)
│   │       ├── practice3_1_controller.rb  # 認可の欠如
│   │       └── practice4_1_controller.rb  # CSRF
│   ├── models/
│   │   ├── user.rb                        # ユーザーモデル
│   │   └── task.rb                        # タスクモデル
│   └── views/
│       └── practices/                     # 演習ビュー
│           ├── index.html.erb             # 演習一覧
│           ├── practice11/                # 演習1-1
│           │   ├── index.html.erb
│           │   └── _answer.html.erb       # 答案
│           ├── practice12/                # 演習1-2
│           ├── practice21/                # 演習2-1
│           ├── practice22/                # 演習2-2
│           ├── practice31/                # 演習3-1
│           └── practice41/                # 演習4-1
├── config/
│   ├── routes.rb                          # ルーティング定義
│   └── database.yml                       # データベース設定
├── db/
│   ├── migrate/                           # マイグレーション
│   └── schema.rb                          # スキーマ
└── test/                                  # テストファイル
```

## 学習の進め方

1. http://localhost:3000 にアクセスして演習一覧を表示
2. 各演習をクリックして脆弱性を試してみる
3. 脆弱性の原因となるコードをコントローラーで特定
4. 「📖 答えを見る」ボタンで修正方法を確認
5. セキュアなコードに修正して動作確認

## 参考資料

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Rails Security Guide](https://guides.rubyonrails.org/security.html)
- [Brakeman - Rails Security Scanner](https://brakemanscanner.org/)

## 開発時の注意

- **脆弱性の修正を依頼された場合**:
  - 各脆弱性の教育的意義を保ちつつ、セキュアなコードへの修正方法を提案する
  - 修正前後の差分を明確に説明する
  - 答案機能（`_answer.html.erb`）に修正内容を追加する

- **新しい演習を追加する場合**:
  - `app/controllers/practices/` にコントローラーを追加
  - `app/views/practices/practice{番号}/` にビューを追加
  - `PracticesController#index` の演習一覧配列に追加
  - `config/routes.rb` にルーティングを追加
  - 答案パーシャル（`_answer.html.erb`）を作成

- **答案機能の実装方法**:
  1. `app/views/practices/practice{番号}/_answer.html.erb` を作成
  2. 修正前後のコード比較と解説を記載
  3. 演習画面に「📖 答えを見る」ボタンと表示エリアを追加

---

*このアプリケーションは教育目的でのみ使用してください。*
