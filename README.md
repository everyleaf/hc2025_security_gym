# Security Gym - セキュリティ学習用タスク管理アプリ

![Ruby Version](https://img.shields.io/badge/ruby-3.3.6-red.svg)
![Rails Version](https://img.shields.io/badge/rails-8.0.3-red.svg)
![License](https://img.shields.io/badge/license-MIT-blue.svg)

## ⚠️ 重要な注意事項

**このアプリケーションには意図的にセキュリティ脆弱性が含まれています。**

- 🚫 本番環境へのデプロイは絶対に行わないでください
- ✅ ローカル環境での学習目的のみでの使用を推奨します
- 📚 Webアプリケーションセキュリティを学ぶための教材です

## 概要

Security GymはRails初学者がWebセキュリティの脆弱性を学ぶための実践的な教材アプリケーションです。シンプルなタスク管理機能を持ちながら、現実のWebアプリケーションで起こりうる典型的なセキュリティ脆弱性を意図的に含んでいます。

### 含まれている脆弱性

このアプリケーションには以下の脆弱性が含まれています：

1. **SQL Injection（SQLインジェクション）** - CWE-89
2. **Cross-Site Scripting（XSS）** - CWE-79
3. **Mass Assignment** - CWE-915
4. **認可の欠如（Broken Access Control）** - CWE-862
5. **CSRF保護の不備** - CWE-352

## 学習目標

このアプリを通して、以下のスキルを習得できます：

- Webアプリケーションの典型的な脆弱性を特定できる
- 各脆弱性がどのように悪用されるかを理解する
- セキュアなコードへ修正する方法を学ぶ
- Railsのセキュリティベストプラクティスを習得する

## 環境要件

- Ruby 3.3.6
- Rails 8.0.3
- SQLite3
- Bundler

## セットアップ

### 1. リポジトリのクローン

```bash
git clone <repository-url>
cd security_gym
```

### 2. 依存関係のインストール

```bash
bundle install
```

### 3. データベースのセットアップ

```bash
bin/rails db:create
bin/rails db:migrate
```

### 4. 開発サーバーの起動

```bash
bin/rails server
```

ブラウザで http://localhost:3000 にアクセスしてください。

## 使い方

### 基本的な使い方

1. **ユーザー登録**: トップページから新規登録
2. **ログイン**: メールアドレスとパスワードでログイン
3. **タスク作成**: タスク一覧から「新しいタスクを作成」
4. **タスク検索**: 検索フォームからタスクを検索

### 脆弱性を試す

#### 1. SQL Injection

検索フォームで以下を入力してみてください：

```
' OR '1'='1
```

すべてのタスクが表示されるはずです。これはSQL Injectionの典型的な例です。

#### 2. XSS (Cross-Site Scripting)

タスクのタイトルに以下を入力してみてください：

```html
<script>alert('XSS')</script>
```

タスク一覧を表示すると、アラートが表示されます。

#### 3. Mass Assignment

ユーザー登録時のフォームに追加のパラメータを送信してみてください。開発者ツールを使用して、フォームに `admin=true` などのフィールドを追加できます。

#### 4. 認可の欠如

ログイン後、URLを直接操作して他のユーザーのタスクを編集してみてください：

```
http://localhost:3000/tasks/1/edit
```

#### 5. CSRF保護の不備

SessionsControllerではCSRF保護がスキップされています。外部サイトからのログアウトリクエストが可能です。

## 脆弱性の修正にチャレンジ

### ステップ1: 脆弱性を特定する

1. `bin/brakeman` を実行してセキュリティスキャンを行う
2. コードレビューで脆弱性を見つける
3. 実際に攻撃を試して脆弱性を確認する

### ステップ2: 脆弱性を理解する

- なぜこのコードが脆弱なのか？
- どのような攻撃が可能か？
- どのような被害が想定されるか？

### ステップ3: セキュアなコードに修正する

各脆弱性の修正例については、`SECURITY_FIXES.md`（別途作成予定）を参照してください。

### ステップ4: 修正を検証する

- 修正後、攻撃が成功しないことを確認
- テストを書いてセキュリティを保証する
- Brakemanで再スキャンして問題が解消されたか確認

## コマンド一覧

```bash
# 開発サーバーの起動
bin/rails server

# コンソールの起動
bin/rails console

# テストの実行
bin/rails test

# セキュリティスキャン（Brakeman）
bin/brakeman

# コードスタイルチェック（RuboCop）
bin/rubocop

# データベースのリセット
bin/rails db:reset

# ルーティングの確認
bin/rails routes
```

## プロジェクト構造

```
security_gym/
├── app/
│   ├── controllers/      # コントローラー（脆弱性を含む）
│   │   ├── users_controller.rb      # Mass Assignment
│   │   ├── sessions_controller.rb   # CSRF
│   │   └── tasks_controller.rb      # SQL Injection, 認可の欠如
│   ├── models/
│   │   ├── user.rb       # ユーザーモデル
│   │   └── task.rb       # タスクモデル
│   └── views/
│       └── tasks/        # XSS脆弱性を含むビュー
├── config/
│   ├── routes.rb         # ルーティング定義
│   └── database.yml      # データベース設定
├── db/
│   ├── migrate/          # マイグレーションファイル
│   └── schema.rb         # データベーススキーマ
├── test/                 # テストファイル
├── CLAUDE.md             # Claude Code用のプロジェクト情報
└── README.md             # このファイル
```

## 学習リソース

### 公式ドキュメント

- [Ruby on Rails Security Guide](https://guides.rubyonrails.org/security.html)
- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Rails API Documentation](https://api.rubyonrails.org/)

### セキュリティツール

- [Brakeman](https://brakemanscanner.org/) - Railsセキュリティスキャナー
- [bundler-audit](https://github.com/rubysec/bundler-audit) - Gem脆弱性チェック

### 推奨書籍

- 「体系的に学ぶ 安全なWebアプリケーションの作り方」徳丸浩
- 「Railsセキュリティガイド」

## よくある質問（FAQ）

### Q: このアプリを本番環境にデプロイしても大丈夫ですか？

A: **絶対にダメです！** このアプリは教育目的で作られており、意図的に脆弱性を含んでいます。本番環境にデプロイすると、実際の攻撃を受ける可能性があります。

### Q: すべての脆弱性を修正したらどうすればいいですか？

A: 素晴らしいです！次のステップとして：
1. テストを書いてセキュリティを保証する
2. 他の脆弱性（例：レート制限の欠如、セッション管理の問題）を探す
3. 実際のプロジェクトにセキュリティベストプラクティスを適用する

### Q: 脆弱性の修正方法がわかりません

A: 以下を参考にしてください：
1. Rails Security Guideを読む
2. Brakemanの出力を確認する
3. OWASP Top 10の解説を読む
4. コミュニティやメンターに質問する

## コントリビューション

このプロジェクトは教育目的です。改善提案やバグ報告は歓迎します。

## ライセンス

MIT License

## 免責事項

このソフトウェアは教育目的でのみ提供されます。作者は、このソフトウェアの使用によって生じたいかなる損害についても責任を負いません。

---

**Happy Learning! 🎓🔒**
