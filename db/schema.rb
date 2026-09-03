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

ActiveRecord::Schema[7.2].define(version: 2026_09_02_173231) do
  create_table "achievement", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_id"
    t.integer "template_version_id"
    t.integer "user_id", null: false
    t.datetime "created", precision: nil, null: false
    t.boolean "public", default: true, null: false
    t.boolean "viewed", default: false, null: false
    t.boolean "image", null: false
    t.text "requirements", null: false
    t.string "title", limit: 200, null: false
    t.text "description", null: false
    t.text "definition", size: :long
    t.text "point_values"
    t.index ["template_id"], name: "template_id"
    t.index ["template_version_id"], name: "template_version_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "achievement_callback", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "achievement_request_id", null: false
    t.string "callback", limit: 256, null: false
    t.index ["achievement_request_id"], name: "FK_achivement_callback_achivement_request"
  end

  create_table "achievement_request", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "template_author_id", null: false
    t.integer "conversation_id"
    t.integer "message_id"
    t.column "type", "enum('request','offer')", default: "request", null: false
    t.datetime "created", precision: nil, null: false
    t.datetime "processed", precision: nil
    t.column "state", "enum('new','approved','rejected','void','canceled')", default: "new", null: false
    t.integer "achievement_id"
    t.integer "template_version_id", null: false
    t.text "reason"
    t.index ["achievement_id"], name: "achievement_id"
    t.index ["conversation_id"], name: "conversation_id"
    t.index ["message_id"], name: "message_id"
    t.index ["template_author_id"], name: "template_author_id"
    t.index ["template_version_id"], name: "template_version_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "auth_assignment", primary_key: ["itemname", "userid"], charset: "utf8mb3", force: :cascade do |t|
    t.string "itemname", limit: 64, null: false
    t.integer "userid", null: false
    t.text "bizrule"
    t.text "data"
    t.index ["itemname"], name: "itemname"
    t.index ["userid"], name: "userid"
  end

  create_table "auth_item", primary_key: "name", id: { type: :string, limit: 64 }, charset: "utf8mb3", force: :cascade do |t|
    t.integer "type", null: false
    t.text "description"
    t.text "bizrule"
    t.text "data"
  end

  create_table "auth_item_child", id: false, charset: "utf8mb3", force: :cascade do |t|
    t.string "parent", limit: 64, null: false
    t.string "child", limit: 64, null: false
    t.index ["child"], name: "child"
    t.index ["parent"], name: "parent"
  end

  create_table "award_suggestion", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "author_user_id", null: false
    t.integer "template_author_id", null: false
    t.integer "suggested_user_id"
    t.text "suggested_email", size: :tiny
    t.string "suggested_tw_id", limit: 20
    t.string "suggested_fb_id", limit: 20
    t.integer "conversation_id", null: false
    t.integer "message_id", null: false
    t.column "state", "enum('accepted','rejected','new')", default: "new", null: false
    t.integer "template_version_id", null: false
    t.datetime "created", precision: nil, null: false
    t.datetime "processed", precision: nil
    t.text "data"
    t.index ["author_user_id"], name: "author_user_id"
    t.index ["conversation_id"], name: "conversation_id"
    t.index ["message_id"], name: "message_id"
    t.index ["suggested_user_id"], name: "suggested_user_id"
    t.index ["template_author_id"], name: "FK_template_author"
    t.index ["template_version_id"], name: "template_version_id"
  end

  create_table "category", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "left", null: false
    t.integer "right", null: false
    t.integer "level", null: false
    t.string "name", limit: 50, null: false
    t.text "custom_url", size: :tiny
    t.index ["left"], name: "left"
    t.index ["level"], name: "level"
    t.index ["right"], name: "right"
  end

  create_table "category_popularity", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "category_id", null: false
    t.decimal "popularity", precision: 10, scale: 2, comment: "average category popularity of public templates"
    t.index ["category_id"], name: "FK_category_popularity_category"
  end

  create_table "comment", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_id"
    t.integer "achievement_id"
    t.integer "user_id", null: false
    t.datetime "created", precision: nil, null: false
    t.text "content", null: false
    t.integer "parent_id"
    t.index ["achievement_id"], name: "achievement_id"
    t.index ["created"], name: "created"
    t.index ["parent_id"], name: "comment_parent_id_index"
    t.index ["template_id"], name: "template_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "contact_message", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.text "name", null: false
    t.text "email", null: false
    t.text "content", null: false
    t.datetime "created", precision: nil, null: false
    t.integer "sender_id"
    t.index ["sender_id"], name: "sender_id"
  end

  create_table "conversation", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "subject", limit: 200, null: false
    t.integer "receiver_id", null: false
    t.integer "sender_id", null: false
    t.index ["receiver_id"], name: "receiver_id"
    t.index ["sender_id"], name: "sender_id"
  end

  create_table "country", primary_key: "name", id: { type: :string, limit: 50, default: "" }, charset: "utf8mb3", force: :cascade do |t|
    t.string "code", limit: 2
    t.index ["code"], name: "code"
  end

  create_table "credibility_vote", primary_key: ["template_id", "user_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_id", null: false
    t.integer "user_id", null: false
    t.integer "value", limit: 1, null: false
    t.index ["template_id"], name: "template_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "difficulty_vote", primary_key: ["template_id", "user_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_id", null: false
    t.integer "user_id", null: false
    t.integer "value", limit: 1, null: false
    t.index ["template_id"], name: "template_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "external_achievement_offer", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "author_user_id", default: 0, null: false
    t.column "state", "enum('new','accepted','canceled')", null: false
    t.column "type", "enum('email','facebook','twitter')", null: false
    t.text "data"
    t.datetime "created", precision: nil, null: false
    t.datetime "processed", precision: nil
    t.integer "template_version_id", null: false
    t.index ["author_user_id"], name: "FK_author_user_di"
    t.index ["template_version_id"], name: "FK_template_version_id"
  end

  create_table "friendship", primary_key: ["user_a_id", "user_b_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_a_id", null: false
    t.boolean "user_a_confirmed", null: false
    t.integer "user_b_id", null: false
    t.boolean "user_b_confirmed", null: false
    t.datetime "date_friends", precision: nil
    t.index ["user_a_id"], name: "user_a_id"
    t.index ["user_b_id"], name: "user_b_id"
  end

  create_table "message", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "conversation_id", null: false
    t.string "subject", limit: 200, null: false
    t.text "content", null: false
    t.datetime "created", precision: nil, null: false
    t.integer "receiver_id", null: false
    t.integer "sender_id", null: false
    t.boolean "viewed", default: false, null: false
    t.boolean "receiver_removed", default: false, null: false
    t.boolean "sender_removed", default: false, null: false
    t.index ["conversation_id"], name: "conversation_id"
    t.index ["receiver_id"], name: "receiver_id"
    t.index ["sender_id"], name: "sender_id"
  end

  create_table "message_upload", primary_key: ["message_id", "upload_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "message_id", null: false
    t.integer "upload_id", null: false
    t.index ["message_id"], name: "message_id"
    t.index ["upload_id"], name: "upload_id"
  end

  create_table "news_item", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.column "type", "enum('achievement','status','avatar')", null: false
    t.datetime "created", precision: nil, null: false
    t.text "data"
    t.index ["user_id"], name: "user_id"
  end

  create_table "oauth_access_grants", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "resource_owner_id", null: false
    t.bigint "application_id", null: false
    t.string "token", null: false
    t.integer "expires_in", null: false
    t.text "redirect_uri", null: false
    t.string "scopes", default: "", null: false
    t.datetime "created_at", null: false
    t.datetime "revoked_at"
    t.index ["application_id"], name: "index_oauth_access_grants_on_application_id"
    t.index ["resource_owner_id"], name: "index_oauth_access_grants_on_resource_owner_id"
    t.index ["token"], name: "index_oauth_access_grants_on_token", unique: true
  end

  create_table "oauth_access_tokens", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "resource_owner_id"
    t.bigint "application_id", null: false
    t.string "token", null: false
    t.string "refresh_token"
    t.integer "expires_in"
    t.string "scopes"
    t.datetime "created_at", null: false
    t.datetime "revoked_at"
    t.string "previous_refresh_token", default: "", null: false
    t.index ["application_id"], name: "index_oauth_access_tokens_on_application_id"
    t.index ["refresh_token"], name: "index_oauth_access_tokens_on_refresh_token", unique: true
    t.index ["resource_owner_id"], name: "index_oauth_access_tokens_on_resource_owner_id"
    t.index ["token"], name: "index_oauth_access_tokens_on_token", unique: true
  end

  create_table "oauth_applications", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "uid", null: false
    t.string "secret", null: false
    t.text "redirect_uri", null: false
    t.string "scopes", default: "", null: false
    t.boolean "confidential", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["uid"], name: "index_oauth_applications_on_uid", unique: true
  end

  create_table "point_value", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.text "title", size: :tiny, null: false
    t.text "value", size: :tiny, null: false
    t.integer "template_version_id", null: false
    t.index ["template_version_id"], name: "FK_point_value_template_version"
  end

  create_table "system_page", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "key", limit: 20, null: false
    t.string "title", limit: 100, null: false
    t.string "description", limit: 128, null: false
    t.string "keywords", limit: 128, null: false
    t.text "content", size: :long, null: false
    t.boolean "is_enabled", default: false, null: false
    t.index ["key"], name: "UQ_page_key", unique: true
  end

  create_table "system_setting", primary_key: "key", id: { type: :string, limit: 50 }, charset: "utf8mb3", force: :cascade do |t|
    t.string "value", null: false
    t.column "type", "enum('boolean','string')", default: "string", null: false
  end

  create_table "tbl_migration", primary_key: "version", id: :string, charset: "latin1", force: :cascade do |t|
    t.integer "apply_time"
  end

  create_table "template", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.decimal "credibility", precision: 10, scale: 2, default: "0.0", null: false
    t.integer "credibility_votes", default: 0, null: false
    t.decimal "difficulty", precision: 10, scale: 2, default: "0.0", null: false
    t.integer "difficulty_votes", default: 0, null: false
    t.integer "requested", default: 0, null: false
    t.integer "awarded", default: 0, null: false
    t.integer "viewed", default: 0, null: false
    t.string "system_type", limit: 50
    t.text "data"
    t.boolean "enabled", default: true, null: false
    t.boolean "of_the_day", default: false, null: false
    t.index ["user_id"], name: "user_id"
  end

  create_table "template_copy_permission", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_id", null: false
    t.integer "user_id", comment: "null value - any user will allow to copy specified template"
    t.datetime "created", precision: nil, null: false
    t.index ["template_id"], name: "FK_template_copy_permission_template"
    t.index ["user_id"], name: "FK_template_copy_permission_user"
  end

  create_table "template_version", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_id", null: false
    t.column "status", "enum('published','pending','draft','archived')", default: "draft", null: false
    t.boolean "was_published", default: false, null: false
    t.boolean "image", default: false, null: false
    t.text "requirements", null: false
    t.string "title", limit: 200, null: false
    t.text "description", null: false
    t.datetime "created", precision: nil, null: false
    t.datetime "published", precision: nil
    t.datetime "unpublished", precision: nil
    t.datetime "rejected_date", precision: nil
    t.text "rejected_message"
    t.decimal "credibility_snapshot", precision: 10, scale: 2
    t.decimal "difficulty_snapshot", precision: 10, scale: 2
    t.integer "credibility_votes_snapshot", default: 0, null: false
    t.integer "difficulty_votes_snapshot", default: 0, null: false
    t.boolean "featured", default: false, null: false
    t.boolean "is_public", default: false, null: false
    t.integer "version", default: 1, null: false
    t.boolean "is_requestable", default: true, null: false
    t.index ["template_id"], name: "template_id"
  end

  create_table "template_version_category", primary_key: ["template_version_id", "category_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_version_id", null: false
    t.integer "category_id", null: false
    t.index ["category_id"], name: "category_id"
    t.index ["template_version_id"], name: "template_version_id"
  end

  create_table "template_version_favorite", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_version_id", null: false
    t.integer "user_id", null: false
    t.datetime "created", precision: nil, null: false
  end

  create_table "template_version_prerequisite", id: false, charset: "latin1", force: :cascade do |t|
    t.integer "template_version_id"
    t.integer "template_id"
    t.index ["template_id"], name: "template_version_prerequisite_template_idx"
    t.index ["template_version_id"], name: "template_version_prerequisite_template_version_idx"
  end

  create_table "template_version_upload", primary_key: ["template_version_id", "upload_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "template_version_id", null: false
    t.integer "upload_id", null: false
    t.index ["template_version_id"], name: "template_version_id"
    t.index ["upload_id"], name: "upload_id"
  end

  create_table "upload", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "name", limit: 100, null: false
    t.string "type", limit: 100, null: false
  end

  create_table "user", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "email", limit: 128, null: false
    t.string "password", limit: 128
    t.string "session", limit: 32
    t.string "name", limit: 50, null: false
    t.string "nickname", limit: 50
    t.string "facebook_uid", limit: 20
    t.string "twitter_uid", limit: 20
    t.datetime "created", precision: nil, null: false
    t.datetime "visited", precision: nil
    t.column "language", "enum('en','ru','ge','fr')", default: "en", null: false
    t.integer "referrals", default: 0, null: false
    t.boolean "confirmed", default: false, null: false
    t.integer "referrer_id"
    t.datetime "sitetemplate_processed", precision: nil
    t.datetime "confirmed_time", precision: nil
    t.datetime "weeklynotice_processed", precision: nil
    t.text "oauth_tokens"
    t.index ["email"], name: "IDX_email"
    t.index ["email"], name: "UQ_user_email", unique: true
    t.index ["facebook_uid"], name: "UQ_user_facebook_uid", unique: true
  end

  create_table "user_auth_task", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.datetime "created", precision: nil, null: false
    t.column "type", "enum('confirm','password_reset','email_change','invite','award')", null: false
    t.string "hash", limit: 32, null: false
    t.text "data"
    t.index ["hash"], name: "UQ_user_auth_task_hash", unique: true
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_auth_token", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "auth_token", limit: 32, null: false
    t.datetime "created", precision: nil, null: false
    t.index ["auth_token"], name: "auth_token", unique: true
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_authority_category", primary_key: ["user_id", "category_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "category_id", null: false
    t.index ["category_id"], name: "category_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_authority_category_settings", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "category_id", null: false
    t.column "type", "enum('authority','not-authority','auto')", default: "auto", null: false
    t.index ["category_id"], name: "category_id"
    t.index ["user_id", "category_id"], name: "user_id"
  end

  create_table "user_credibility", primary_key: ["user_id", "category_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "category_id", null: false
    t.decimal "value", precision: 10, scale: 2, null: false
    t.integer "votes", default: 0, null: false
    t.index ["category_id"], name: "category_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_credibility_vote", id: false, charset: "utf8mb3", force: :cascade do |t|
    t.integer "voter_id", null: false
    t.integer "user_id", null: false
    t.integer "category_id", null: false
    t.integer "template_id", null: false
    t.integer "value", null: false
    t.index ["category_id"], name: "category_id"
    t.index ["template_id"], name: "FK_user_credibility_vote_template"
    t.index ["user_id"], name: "user_id"
    t.index ["voter_id"], name: "voter_id"
  end

  create_table "user_facebook_request", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.datetime "created", precision: nil, null: false
    t.string "code", limit: 32, null: false
    t.text "data", null: false
    t.index ["code"], name: "code", unique: true
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_news_view", primary_key: ["user_id", "news_item_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "news_item_id", null: false
    t.index ["news_item_id"], name: "news_item_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_profile", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.column "gender", "enum('male','female','unknown')", default: "unknown", null: false
    t.string "status", limit: 200
    t.string "country", limit: 50
    t.string "city", limit: 50
    t.date "birthdate"
    t.string "interests"
    t.boolean "picture", default: false, null: false
    t.datetime "updated", precision: nil
    t.index ["country"], name: "country"
    t.index ["user_id"], name: "UQ_user_profile_user_id", unique: true
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_setting", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "key", limit: 50, null: false
    t.string "value", limit: 50, null: false
    t.index ["user_id", "key"], name: "UQ_user_key", unique: true
    t.index ["user_id"], name: "user_id"
  end

  create_table "user_template_view", primary_key: ["user_id", "template_id"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "template_id", null: false
    t.datetime "created", precision: nil, null: false
    t.index ["template_id"], name: "template_id"
    t.index ["user_id"], name: "user_id"
  end

  add_foreign_key "achievement", "template", name: "FK_achievement_template", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement", "template_version", name: "FK_achievement_template_version", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement", "user", name: "FK_achievement_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement_callback", "achievement_request", name: "FK_achivement_callback_achivement_request", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement_request", "achievement", name: "FK_request_achievement", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement_request", "conversation", name: "FK_request_conversation", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement_request", "message", name: "achievement_request_ibfk_1", on_update: :nullify, on_delete: :nullify
  add_foreign_key "achievement_request", "template_version", name: "FK_achievement_request_template_version", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement_request", "user", column: "template_author_id", name: "achievement_request_ibfk_2", on_update: :cascade, on_delete: :cascade
  add_foreign_key "achievement_request", "user", name: "FK_request_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "auth_assignment", "auth_item", column: "itemname", primary_key: "name", name: "FK_auth_assignment_auth_item", on_update: :cascade, on_delete: :cascade
  add_foreign_key "auth_assignment", "user", column: "userid", name: "FK_auth_assignment_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "auth_item_child", "auth_item", column: "child", primary_key: "name", name: "FK_auth_item_child", on_update: :cascade, on_delete: :cascade
  add_foreign_key "auth_item_child", "auth_item", column: "parent", primary_key: "name", name: "FK_auth_item_parent", on_update: :cascade, on_delete: :cascade
  add_foreign_key "award_suggestion", "conversation", name: "FK_conversation", on_update: :cascade, on_delete: :cascade
  add_foreign_key "award_suggestion", "message", name: "FK_message", on_update: :cascade, on_delete: :cascade
  add_foreign_key "award_suggestion", "template_version", name: "FK_template_version", on_update: :cascade, on_delete: :cascade
  add_foreign_key "award_suggestion", "user", column: "author_user_id", name: "FK_author", on_update: :cascade, on_delete: :cascade
  add_foreign_key "award_suggestion", "user", column: "suggested_user_id", name: "FK_suggested_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "award_suggestion", "user", column: "template_author_id", name: "FK_template_author", on_update: :cascade, on_delete: :cascade
  add_foreign_key "category_popularity", "category", name: "FK_category_popularity_category", on_delete: :cascade
  add_foreign_key "comment", "achievement", name: "FK_comment_achievement", on_update: :cascade, on_delete: :cascade
  add_foreign_key "comment", "comment", column: "parent_id", name: "comment_parent_id", on_update: :cascade, on_delete: :cascade
  add_foreign_key "comment", "template", name: "FK_comment_template", on_update: :cascade, on_delete: :cascade
  add_foreign_key "comment", "user", name: "FK_comment_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "contact_message", "user", column: "sender_id", name: "FK_user_contact_message", on_update: :cascade, on_delete: :nullify
  add_foreign_key "conversation", "user", column: "receiver_id", name: "FK_conversation_receiver", on_update: :cascade, on_delete: :cascade
  add_foreign_key "conversation", "user", column: "sender_id", name: "FK_conversation_sender", on_update: :cascade, on_delete: :cascade
  add_foreign_key "credibility_vote", "template", name: "FK_credibility_vote_template", on_update: :cascade, on_delete: :cascade
  add_foreign_key "credibility_vote", "user", name: "FK_credibility_vote_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "difficulty_vote", "template", name: "FK_difficulty_vote_template", on_update: :cascade, on_delete: :cascade
  add_foreign_key "difficulty_vote", "user", name: "FK_difficulty_vote_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "external_achievement_offer", "template_version", name: "FK_template_version_id", on_update: :cascade, on_delete: :cascade
  add_foreign_key "external_achievement_offer", "user", column: "author_user_id", name: "FK_author_user_di", on_update: :cascade, on_delete: :cascade
  add_foreign_key "friendship", "user", column: "user_a_id", name: "FK_friendship_user_a", on_update: :cascade, on_delete: :cascade
  add_foreign_key "friendship", "user", column: "user_b_id", name: "FK_friendship_user_b", on_update: :cascade, on_delete: :cascade
  add_foreign_key "message", "conversation", name: "FK_message_conversation", on_update: :cascade, on_delete: :cascade
  add_foreign_key "message", "user", column: "receiver_id", name: "FK_message_sender", on_update: :cascade, on_delete: :cascade
  add_foreign_key "message", "user", column: "sender_id", name: "FK_message_receiver", on_update: :cascade, on_delete: :cascade
  add_foreign_key "message_upload", "message", name: "FK_message_upload_message", on_update: :cascade, on_delete: :cascade
  add_foreign_key "message_upload", "upload", name: "FK_message_upload_upload", on_update: :cascade, on_delete: :cascade
  add_foreign_key "news_item", "user", name: "FK_news_item_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "oauth_access_grants", "oauth_applications", column: "application_id"
  add_foreign_key "oauth_access_tokens", "oauth_applications", column: "application_id"
  add_foreign_key "point_value", "template_version", name: "FK_point_value_template_version", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template", "user", name: "FK_template_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template_copy_permission", "template", name: "FK_template_copy_permission_template", on_delete: :cascade
  add_foreign_key "template_copy_permission", "user", name: "FK_template_copy_permission_user", on_delete: :cascade
  add_foreign_key "template_version", "template", name: "FK_tv_template", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template_version_category", "category", name: "FK_tvc_category", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template_version_category", "template_version", name: "FK_tvc_template_version", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template_version_prerequisite", "template", name: "template_id", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template_version_prerequisite", "template_version", name: "template_version_id", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template_version_upload", "template_version", name: "FK_tvu_template_version", on_update: :cascade, on_delete: :cascade
  add_foreign_key "template_version_upload", "upload", name: "FK_tvu_upload", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_auth_task", "user", name: "FK_user_auth_task_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_auth_token", "user", name: "user_auth_token_ibfk_1", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_authority_category", "category", name: "FK_authority_category_category", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_authority_category", "user", name: "FK_authority_category_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_authority_category_settings", "category", name: "user_authority_category_settings_ibfk_2", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_authority_category_settings", "user", name: "user_authority_category_settings_ibfk_1", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_credibility", "category", name: "FK_user_credibility_category", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_credibility", "user", name: "FK_user_credibility_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_credibility_vote", "category", name: "FK_user_credibility_vote_category", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_credibility_vote", "template", name: "FK_user_credibility_vote_template", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_credibility_vote", "user", column: "voter_id", name: "user_credibility_vote_ibfk_1", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_credibility_vote", "user", name: "FK_user_credibility_vote_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_facebook_request", "user", name: "user_facebook_request_ibfk_1", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_news_view", "news_item", name: "FK_news_view_item", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_news_view", "user", name: "FK_news_view_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_profile", "country", column: "country", primary_key: "name", name: "FK_user_profile_country", on_update: :cascade
  add_foreign_key "user_profile", "user", name: "FK_user_profile_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_setting", "user", name: "FK_user_setting_user", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_template_view", "template", name: "FK_user_template_view_template", on_update: :cascade, on_delete: :cascade
  add_foreign_key "user_template_view", "user", name: "FK_user_template_view_user", on_update: :cascade, on_delete: :cascade
end
