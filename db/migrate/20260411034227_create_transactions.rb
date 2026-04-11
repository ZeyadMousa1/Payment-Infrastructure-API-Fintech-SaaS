class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.references :from_wallet, null: false, foreign_key: { to_table: :wallets }, type: :uuid
      t.references :to_wallet,   null: false, foreign_key: { to_table: :wallets }, type: :uuid

      t.bigint :amount_cents, null: false
      t.bigint :fee_cents,    null: false, default: 0
      t.string :currency,     null: false, default: "USD"
      t.string :state,        null: false, default: "pending"
      t.string :type,         null: false
      t.jsonb  :metadata,     null: false, default: {}

      t.timestamps null: false
    end

    add_index :transactions, :state
    add_index :transactions, :type
    add_index :transactions, :created_at
    add_index :transactions, [:from_wallet_id, :state]
    add_index :transactions, [:to_wallet_id,   :state]
    add_index :transactions, :metadata, using: :gin
  end
end