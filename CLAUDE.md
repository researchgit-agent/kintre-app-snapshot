# my-app — 筋トレ記録アプリ

Ruby on Rails 製の筋トレ記録 Web アプリ。Hotwire (Turbo + Stimulus) を使ったリアクティブな UI が特徴。

## 技術スタック

- **バックエンド**: Ruby on Rails 8.x
- **フロントエンド**: Hotwire (Turbo Streams + Stimulus)
- **CSS**: カスタム CSS（application.css に一元管理）
- **DB**: SQLite（development）
- **認証**: Rails 標準の has_secure_password + セッション管理
- **デプロイ**: Fly.io（Kamal）

## ドメインモデル

```
User
  └─ has_many WorkoutLog
        └─ belongs_to Exercise
        └─ has_many WorkoutSet

Exercise
  - name, body_part (胸/背中/肩/腕/脚/腹/その他)
  - equipment_types (JSON配列: ダンベル/バーベル/スミスマシン)

WorkoutLog
  - performed_on (日付)
  - position (同日内の表示順)
  - low_weight / medium_weight / high_weight (重量プリセット)

WorkoutSet
  - set_number, reps, weight, equipment_type
```

## 画面・ルーティング

| URL | コントローラー | 説明 |
|-----|-------------|------|
| `/` | CalendarController#index | 月別カレンダー（部位別ドット表示） |
| `/daily/:date` | DailyWorkoutsController#show | 特定日のトレーニング一覧 |
| `/workout_logs/:id` | WorkoutLogsController#show | 種目ログ詳細（旧ビュー） |
| `/exercises` | ExercisesController | 種目マスタ管理（CRUD） |

## コントローラー概要

- **WorkoutLogsController** — 種目ログの作成・削除・上下並び替え・重量プリセット更新 (`weight_level_update`)
- **WorkoutSetsController** — セットの追加・削除・`bulk_update`（インライン自動保存）・個別 update
- **DailyWorkoutsController** — 日別ビュー用（読み取りのみ）
- **CalendarController** — 月別カレンダー用（読み取りのみ）

## Stimulus コントローラー

| ファイル | 役割 |
|---------|------|
| `inline_edit_controller.js` | 入力変更時にフォームを自動送信（auto-save） |
| `weight_level_controller.js` | 低/中/高 重量プリセットのスライダー操作 + セット全行への一括適用 |
| `interval_timer_controller.js` | チェックボタン押下後のインターバルタイマー（オーバーレイ表示） |
| `menu_selector_controller.js` | 「メニューを追加」リストのトグル |

## 主要な UI フロー

1. カレンダーで日付をクリック → 日別画面へ
2. 「メニューを追加」から種目を選ぶ → WorkoutLog 作成（Turbo Stream）
3. 「セット追加」→ WorkoutSet 作成（前回同種目のデータを自動プリセット）
4. 重量・回数を直接入力 → change イベントで `bulk_update` を自動送信
5. チェックボタン（✔）を押す → インターバルタイマー起動
6. 重量プリセット（低/中/高）を入力 → スライダーで選んで「適用」→ 全セットに一括反映

## ファイル構成（主要部分）

```
app/
  controllers/
    workout_logs_controller.rb
    workout_sets_controller.rb
    daily_workouts_controller.rb
    calendar_controller.rb
    exercises_controller.rb
  models/
    workout_log.rb / workout_set.rb / exercise.rb / user.rb
  views/
    daily_workouts/show.html.erb       # 日別メイン画面
    workout_logs/_workout_log.html.erb # 種目カード（partial）
    workout_sets/_workout_set.html.erb # セット行（partial）
    calendar/index.html.erb
  javascript/controllers/
    inline_edit_controller.js
    weight_level_controller.js
    interval_timer_controller.js
  assets/stylesheets/application.css
config/routes.rb
db/schema.rb
```
