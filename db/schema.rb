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

ActiveRecord::Schema[8.1].define(version: 2025_12_29_103701) do
  create_table "approvals", force: :cascade do |t|
    t.string "approver_role"
    t.string "comments"
    t.datetime "created_at", null: false
    t.integer "document_id", null: false
    t.string "status"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["document_id"], name: "index_approvals_on_document_id"
    t.index ["user_id"], name: "index_approvals_on_user_id"
  end

  create_table "document_audit_logs", force: :cascade do |t|
    t.string "action"
    t.datetime "created_at", null: false
    t.integer "document_id", null: false
    t.string "from_state"
    t.string "metadata"
    t.string "to_state"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["document_id"], name: "index_document_audit_logs_on_document_id"
    t.index ["user_id"], name: "index_document_audit_logs_on_user_id"
  end

  create_table "documents", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "document_type"
    t.string "state"
    t.string "title"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_documents_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "type", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "approvals", "documents"
  add_foreign_key "approvals", "users"
  add_foreign_key "document_audit_logs", "documents"
  add_foreign_key "document_audit_logs", "users"
  add_foreign_key "documents", "users"
end
