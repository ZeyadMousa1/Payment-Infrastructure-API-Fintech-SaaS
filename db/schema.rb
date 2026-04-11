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

ActiveRecord::Schema[8.1].define(version: 2026_04_11_211122) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "api_keys", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.string "key_hash", null: false
    t.datetime "last_used_at"
    t.string "name", null: false
    t.uuid "organization_id", null: false
    t.string "status", default: "active", null: false
    t.datetime "updated_at", null: false
    t.index ["key_hash"], name: "index_api_keys_on_key_hash", unique: true
    t.index ["organization_id"], name: "index_api_keys_on_organization_id"
    t.index ["status"], name: "index_api_keys_on_status"
  end

  create_table "audit_logs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.jsonb "payload", default: {}, null: false
    t.uuid "transaction_id", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id"
    t.index ["action"], name: "index_audit_logs_on_action"
    t.index ["created_at"], name: "index_audit_logs_on_created_at"
    t.index ["payload"], name: "index_audit_logs_on_payload", using: :gin
    t.index ["transaction_id", "created_at"], name: "index_audit_logs_on_transaction_id_and_created_at"
    t.index ["transaction_id"], name: "index_audit_logs_on_transaction_id"
    t.index ["user_id"], name: "index_audit_logs_on_user_id"
  end

  create_table "invoices", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.bigint "amount_cents", null: false
    t.datetime "created_at", null: false
    t.date "due_date", null: false
    t.uuid "organization_id", null: false
    t.date "paid_at"
    t.string "status", default: "pending", null: false
    t.uuid "subscription_id", null: false
    t.datetime "updated_at", null: false
    t.index ["due_date"], name: "index_invoices_on_due_date"
    t.index ["organization_id", "status"], name: "index_invoices_on_organization_id_and_status"
    t.index ["organization_id"], name: "index_invoices_on_organization_id"
    t.index ["status"], name: "index_invoices_on_status"
    t.index ["subscription_id"], name: "index_invoices_on_subscription_id"
  end

  create_table "organizations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.string "status", default: "active", null: false
    t.datetime "updated_at", null: false
  end

  create_table "plans", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.decimal "commission_rate", precision: 5, scale: 4, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.jsonb "features", default: {}, null: false
    t.bigint "monthly_limit_cents", default: 0, null: false
    t.string "name", null: false
    t.bigint "price_cents", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_plans_on_active"
    t.index ["features"], name: "index_plans_on_features", using: :gin
    t.index ["name"], name: "index_plans_on_name", unique: true
  end

  create_table "subscriptions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "ends_at"
    t.uuid "organization_id", null: false
    t.uuid "plan_id", null: false
    t.date "starts_at", null: false
    t.string "status", default: "trial", null: false
    t.date "trial_ends_at"
    t.datetime "updated_at", null: false
    t.index ["organization_id", "status"], name: "index_subscriptions_on_organization_id_and_status"
    t.index ["organization_id"], name: "index_subscriptions_on_organization_id"
    t.index ["plan_id"], name: "index_subscriptions_on_plan_id"
    t.index ["status"], name: "index_subscriptions_on_status"
  end

  create_table "transactions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.bigint "amount_cents", null: false
    t.datetime "created_at", null: false
    t.string "currency", default: "USD", null: false
    t.bigint "fee_cents", default: 0, null: false
    t.uuid "from_wallet_id", null: false
    t.jsonb "metadata", default: {}, null: false
    t.string "state", default: "pending", null: false
    t.uuid "to_wallet_id", null: false
    t.string "type", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_transactions_on_created_at"
    t.index ["from_wallet_id", "state"], name: "index_transactions_on_from_wallet_id_and_state"
    t.index ["from_wallet_id"], name: "index_transactions_on_from_wallet_id"
    t.index ["metadata"], name: "index_transactions_on_metadata", using: :gin
    t.index ["state"], name: "index_transactions_on_state"
    t.index ["to_wallet_id", "state"], name: "index_transactions_on_to_wallet_id_and_state"
    t.index ["to_wallet_id"], name: "index_transactions_on_to_wallet_id"
    t.index ["type"], name: "index_transactions_on_type"
  end

  create_table "users", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.uuid "organization_id", null: false
    t.string "password_digest", null: false
    t.string "role", default: "member", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["organization_id"], name: "index_users_on_organization_id"
    t.index ["role"], name: "index_users_on_role"
  end

  create_table "wallets", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.bigint "balance_cents", default: 0, null: false
    t.datetime "created_at", null: false
    t.string "currency", default: "USD", null: false
    t.uuid "organization_id", null: false
    t.string "status", default: "active", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_wallets_on_organization_id"
    t.index ["status"], name: "index_wallets_on_status"
  end

  add_foreign_key "api_keys", "organizations"
  add_foreign_key "audit_logs", "transactions"
  add_foreign_key "audit_logs", "users"
  add_foreign_key "invoices", "organizations"
  add_foreign_key "invoices", "subscriptions"
  add_foreign_key "subscriptions", "organizations"
  add_foreign_key "subscriptions", "plans"
  add_foreign_key "transactions", "wallets", column: "from_wallet_id"
  add_foreign_key "transactions", "wallets", column: "to_wallet_id"
  add_foreign_key "users", "organizations"
  add_foreign_key "wallets", "organizations"
end
