class CreateVendors < ActiveRecord::Migration[8.0]
  def change
    create_table :vendors do |t|
      t.string :description
      t.belongs_to :category, foreign_key: true

      t.timestamps
    end
  end
end
