class CreateInvoices < ActiveRecord::Migration[8.1]
  def change
    create_table :invoices, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.references :organization, null: false, foreign_key: true, type: :uuid
      t.references :subscription, null: false, foreign_key: true, type: :uuid

      t.bigint :amount_cents, null: false
      t.string :status,       null: false, default: "pending"
      t.date   :due_date,     null: false
      t.date   :paid_at

      t.timestamps null: false
    end

    add_index :invoices, :status
    add_index :invoices, :due_date
    add_index :invoices, [:organization_id, :status]
  end
end