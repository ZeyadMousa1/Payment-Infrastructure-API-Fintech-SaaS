class CreateWallets < ActiveRecord::Migration[8.1]
  def change
    create_table :wallets, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.references :organization, null: false, foreign_key: true, type: :uuid

      t.bigint :balance_cents, null: false, default: 0
      t.string :currency,      null: false, default: "USD"
      t.string :status,        null: false, default: "active"

      t.timestamps null: false
    end

    add_index :wallets, :status
  end
end
