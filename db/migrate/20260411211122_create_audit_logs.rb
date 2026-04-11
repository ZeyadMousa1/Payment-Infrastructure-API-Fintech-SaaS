class CreateAuditLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_logs, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.references :transaction, null: false, foreign_key: true, type: :uuid
      t.references :user,        null: true,  foreign_key: true, type: :uuid

      t.string :action,  null: false
      t.jsonb  :payload, null: false, default: {}

      t.timestamps null: false
    end

    add_index :audit_logs, :action
    add_index :audit_logs, :created_at
    add_index :audit_logs, [:transaction_id, :created_at]
    add_index :audit_logs, :payload, using: :gin
  end
end