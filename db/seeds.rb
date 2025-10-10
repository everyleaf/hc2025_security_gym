# サンプルデータ作成
puts "Creating sample data..."

# ユーザーを作成
user1 = User.find_or_create_by!(email: "alice@example.com") do |u|
  u.name = "Alice"
  u.password = "password123"
  u.password_confirmation = "password123"
end

user2 = User.find_or_create_by!(email: "bob@example.com") do |u|
  u.name = "Bob"
  u.password = "password123"
  u.password_confirmation = "password123"
end

user3 = User.find_or_create_by!(email: "test01@example.com") do |u|
  u.name = "テスト01"
  u.password = "password--"
  u.password_confirmation = "password--"
end

puts "Created users: #{User.count}"

# タスクを作成
tasks_data = [
  {
    user: user1,
    title: "買い物リスト",
    description: "牛乳、パン、卵を買う"
  },
  {
    user: user1,
    title: "会議の準備",
    description: "明日の会議資料を作成する"
  },
  {
    user: user1,
    title: "XSS テスト用タスク",
    description: "このタスクは XSS の演習用です。タイトルに <script>alert('XSS')</script> を含むタスクを作成してみてください。"
  },
  {
    user: user2,
    title: "レポート作成",
    description: "月次レポートをまとめる"
  },
  {
    user: user2,
    title: "コードレビュー",
    description: "プルリクエスト #123 のレビュー"
  },
  {
    user: user2,
    title: "SQL Injection テスト用",
    description: "検索で % を入力すると全てのタスクが表示されます"
  }
]

tasks_data.each do |data|
  Task.find_or_create_by!(title: data[:title], user: data[:user]) do |t|
    t.description = data[:description]
  end
end

puts "Created tasks: #{Task.count}"
puts ""
puts "Sample data created successfully!"
puts ""
puts "Sample users:"
puts "  Email: alice@example.com, Password: password123"
puts "  Email: bob@example.com, Password: password123"
