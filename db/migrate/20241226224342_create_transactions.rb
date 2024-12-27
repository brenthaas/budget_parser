class CreateTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :transactions do |t|
      t.string :description
      t.date :happened_on
      t.float :amount, precision: 2
      t.belongs_to :vendor, null: false, foreign_key: true

      t.timestamps
    end
  end
end
