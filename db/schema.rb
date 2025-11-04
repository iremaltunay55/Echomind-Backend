# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_11_04_110000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "course_enrollments", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.decimal "progress_percentage", precision: 5, scale: 2, default: "0.0", null: false
    t.string "status", default: "active", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["course_id"], name: "index_course_enrollments_on_course_id"
    t.index ["status"], name: "index_course_enrollments_on_status"
    t.index ["user_id", "course_id"], name: "index_course_enrollments_on_user_id_and_course_id", unique: true
    t.index ["user_id"], name: "index_course_enrollments_on_user_id"
  end

  create_table "courses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "estimated_duration_minutes", default: 0, null: false
    t.string "icon_url"
    t.string "level", default: "mixed", null: false
    t.string "slug", null: false
    t.string "target_skill"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["level"], name: "index_courses_on_level"
    t.index ["slug"], name: "index_courses_on_slug", unique: true
  end

  create_table "exercise_submissions", force: :cascade do |t|
    t.integer "attempt_number", default: 1, null: false
    t.datetime "created_at", null: false
    t.bigint "exercise_id", null: false
    t.text "feedback"
    t.jsonb "response_content", default: {}, null: false
    t.integer "score", default: 0, null: false
    t.datetime "submitted_at", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["exercise_id"], name: "index_exercise_submissions_on_exercise_id"
    t.index ["submitted_at"], name: "index_exercise_submissions_on_submitted_at"
    t.index ["user_id", "exercise_id"], name: "index_exercise_submissions_on_user_id_and_exercise_id"
    t.index ["user_id"], name: "index_exercise_submissions_on_user_id"
  end

  create_table "exercises", force: :cascade do |t|
    t.jsonb "answer_key", default: {}, null: false
    t.jsonb "content", default: {}, null: false
    t.datetime "created_at", null: false
    t.string "difficulty", default: "intermediate", null: false
    t.integer "estimated_time_seconds", default: 0, null: false
    t.string "exercise_type", default: "multiple_choice", null: false
    t.text "explanation"
    t.bigint "lesson_id", null: false
    t.integer "order_index", default: 0, null: false
    t.text "prompt", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["difficulty"], name: "index_exercises_on_difficulty"
    t.index ["exercise_type"], name: "index_exercises_on_exercise_type"
    t.index ["lesson_id", "order_index"], name: "index_exercises_on_lesson_id_and_order_index"
    t.index ["lesson_id"], name: "index_exercises_on_lesson_id"
  end

  create_table "lesson_progresses", force: :cascade do |t|
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "last_accessed_at"
    t.bigint "lesson_id", null: false
    t.text "notes"
    t.integer "score", default: 0, null: false
    t.string "status", default: "not_started", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["lesson_id"], name: "index_lesson_progresses_on_lesson_id"
    t.index ["status"], name: "index_lesson_progresses_on_status"
    t.index ["user_id", "lesson_id"], name: "index_lesson_progresses_on_user_id_and_lesson_id", unique: true
    t.index ["user_id"], name: "index_lesson_progresses_on_user_id"
  end

  create_table "lessons", force: :cascade do |t|
    t.text "content"
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "estimated_duration_minutes", default: 0, null: false
    t.string "media_url"
    t.text "objective"
    t.integer "order_index", default: 0, null: false
    t.string "slug", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id", "slug"], name: "index_lessons_on_course_id_and_slug", unique: true
    t.index ["course_id"], name: "index_lessons_on_course_id"
    t.index ["order_index"], name: "index_lessons_on_order_index"
  end

  create_table "package_features", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "order_index", default: 0, null: false
    t.bigint "package_id", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["package_id", "order_index"], name: "index_package_features_on_package_id_and_order_index"
    t.index ["package_id"], name: "index_package_features_on_package_id"
  end

  create_table "packages", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.string "currency", default: "USD", null: false
    t.text "description"
    t.integer "duration_in_days", default: 30, null: false
    t.text "feature_summary"
    t.string "level"
    t.integer "price_cents", default: 0, null: false
    t.string "slug", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_packages_on_active"
    t.index ["level"], name: "index_packages_on_level"
    t.index ["slug"], name: "index_packages_on_slug", unique: true
  end

  create_table "sentences", force: :cascade do |t|
    t.string "audio_url"
    t.datetime "created_at", null: false
    t.bigint "lesson_id", null: false
    t.integer "order_index", default: 0, null: false
    t.string "text", null: false
    t.string "translation"
    t.datetime "updated_at", null: false
    t.index ["lesson_id", "order_index"], name: "index_sentences_on_lesson_id_and_order_index"
    t.index ["lesson_id"], name: "index_sentences_on_lesson_id"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.boolean "auto_renew", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.jsonb "metadata", default: {}, null: false
    t.bigint "package_id", null: false
    t.string "payment_provider"
    t.string "payment_reference"
    t.datetime "started_at"
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["auto_renew"], name: "index_subscriptions_on_auto_renew"
    t.index ["package_id"], name: "index_subscriptions_on_package_id"
    t.index ["status"], name: "index_subscriptions_on_status"
    t.index ["user_id", "package_id", "status"], name: "index_subscriptions_on_user_package_status"
    t.index ["user_id"], name: "index_subscriptions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "avatar_url"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "first_name"
    t.string "language_level"
    t.string "last_name"
    t.datetime "last_sign_in_at"
    t.text "learning_goal"
    t.string "native_language"
    t.string "password_digest", null: false
    t.string "role", default: "student", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  add_foreign_key "course_enrollments", "courses"
  add_foreign_key "course_enrollments", "users"
  add_foreign_key "exercise_submissions", "exercises"
  add_foreign_key "exercise_submissions", "users"
  add_foreign_key "exercises", "lessons"
  add_foreign_key "lesson_progresses", "lessons"
  add_foreign_key "lesson_progresses", "users"
  add_foreign_key "lessons", "courses"
  add_foreign_key "package_features", "packages"
  add_foreign_key "sentences", "lessons"
  add_foreign_key "subscriptions", "packages"
  add_foreign_key "subscriptions", "users"
end
