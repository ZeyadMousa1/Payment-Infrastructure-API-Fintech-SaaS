class CreateSubscriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :subscriptions, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.references :organization, null: false, foreign_key: true, type: :uuid
      t.references :plan,         null: false, foreign_key: true, type: :uuid

      t.string :status,        null: false, default: "trial"
      t.date   :starts_at,     null: false
      t.date   :ends_at
      t.date   :trial_ends_at

      t.timestamps null: false
    end

    add_index :subscriptions, :status
    add_index :subscriptions, [:organization_id, :status]
  end
end