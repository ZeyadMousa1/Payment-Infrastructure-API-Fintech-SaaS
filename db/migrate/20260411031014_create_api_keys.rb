class CreateApiKeys < ActiveRecord::Migration[8.1]
  def change
    create_table :api_keys, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.references :organization, null: false, foreign_key: true, type: :uuid

      t.string :name, null: false
      t.string :key_hash, null: false
      t.string :status, null: false, default: "active"
      t.datetime :expires_at
      t.datetime :last_used_at

      t.timestamps
    end
    add_index :api_keys, :key_hash, unique: true
    add_index :api_keys, :status
  end
end
