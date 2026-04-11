class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users, id: :uuid, default: -> { "gen_random_uuid()" }do |t|
      t.references :organization, type: :uuid, null: false, foreign_key: true

      t.string :name, null: false
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :role, default: "member", null: false

      t.timestamps null: false

    end

    add_index :users, :email, unique: true
    add_index :users, :role
  end
end
