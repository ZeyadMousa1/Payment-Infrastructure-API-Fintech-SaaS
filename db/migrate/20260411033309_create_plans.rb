class CreatePlans < ActiveRecord::Migration[8.1]
  def change
    create_table :plans, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.string  :name,                 null: false
      t.bigint  :price_cents,          null: false, default: 0
      t.bigint  :monthly_limit_cents,  null: false, default: 0
      t.decimal :commission_rate,      null: false, default: 0.0, precision: 5, scale: 4
      t.jsonb   :features,             null: false, default: {}
      t.boolean :active,               null: false, default: true

      t.timestamps null: false
    end

    add_index :plans, :active
    add_index :plans, :name, unique: true
    add_index :plans, :features, using: :gin
  end
end