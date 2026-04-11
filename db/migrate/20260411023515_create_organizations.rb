class CreateOrganizations < ActiveRecord::Migration[8.1]
  def change
    create_table :organizations, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.string :name, null: false
      t.string :slug,   null: false
      t.string :status, null: false, default: "active"
      t.timestamps
    end
  end
end
