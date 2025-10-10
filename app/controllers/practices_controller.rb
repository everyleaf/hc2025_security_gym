class PracticesController < ApplicationController
  def index
    @practices = [
      {
        id: "1-1",
        title: "SQL Injection",
        description: "検索機能における SQL Injection の脆弱性",
        difficulty: "初級",
        cwe: "CWE-89"
      },
      {
        id: "1-2",
        title: "Cross-Site Scripting (XSS)",
        description: "タスク一覧におけるXSSの脆弱性",
        difficulty: "初級",
        cwe: "CWE-79"
      },
      {
        id: "2-1",
        title: "Mass Assignment (ユーザー登録)",
        description: "ユーザー登録におけるMass Assignmentの脆弱性",
        difficulty: "中級",
        cwe: "CWE-915"
      },
      {
        id: "2-2",
        title: "Mass Assignment (タスク作成)",
        description: "タスク作成におけるMass Assignmentの脆弱性",
        difficulty: "中級",
        cwe: "CWE-915"
      },
      {
        id: "3-1",
        title: "認可の欠如 (Broken Access Control)",
        description: "タスク編集・削除における認可チェックの欠如",
        difficulty: "中級",
        cwe: "CWE-862"
      },
      {
        id: "4-1",
        title: "CSRF保護の不備",
        description: "ログイン・ログアウトにおけるCSRF保護の不備",
        difficulty: "上級",
        cwe: "CWE-352"
      }
    ]
  end
end
