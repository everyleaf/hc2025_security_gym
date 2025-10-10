Rails.application.routes.draw do
  # 演習一覧をルートに設定
  root "practices#index"

  # 演習一覧
  get "practices", to: "practices#index"

  # 演習 1-1: SQL Injection
  get "practices/1-1", to: "practices/practice_1_1#index", as: :practices_1_1
  get "practices/1-1/search", to: "practices/practice_1_1#search", as: :practices_1_1_search

  # 演習 1-2: XSS
  get "practices/1-2", to: "practices/practice_1_2#index", as: :practices_1_2
  get "practices/1-2/new", to: "practices/practice_1_2#new", as: :practices_1_2_new
  post "practices/1-2", to: "practices/practice_1_2#create"

  # 演習 2-1: Mass Assignment (ユーザー登録)
  get "practices/2-1", to: "practices/practice_2_1#index", as: :practices_2_1
  post "practices/2-1", to: "practices/practice_2_1#create"

  # 演習 2-2: Mass Assignment (タスク作成)
  get "practices/2-2", to: "practices/practice_2_2#index", as: :practices_2_2
  post "practices/2-2", to: "practices/practice_2_2#create"

  # 演習 3-1: 認可の欠如
  get "practices/3-1", to: "practices/practice_3_1#index", as: :practices_3_1
  get "practices/3-1/new", to: "practices/practice_3_1#new", as: :practices_3_1_new
  post "practices/3-1", to: "practices/practice_3_1#create"
  get "practices/3-1/:id/edit", to: "practices/practice_3_1#edit", as: :practices_3_1_edit
  patch "practices/3-1/:id", to: "practices/practice_3_1#update", as: :practices_3_1_update
  delete "practices/3-1/:id", to: "practices/practice_3_1#destroy", as: :practices_3_1_destroy

  # 演習 4-1: CSRF保護の不備
  get "practices/4-1", to: "practices/practice_4_1#index", as: :practices_4_1
  post "practices/4-1/login", to: "practices/practice_4_1#login_create", as: :practices_4_1_login
  delete "practices/4-1/logout", to: "practices/practice_4_1#logout", as: :practices_4_1_logout

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
