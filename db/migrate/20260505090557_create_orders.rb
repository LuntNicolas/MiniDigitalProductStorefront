class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :buyer_email
      t.references :product, null: false, foreign_key: true

      t.timestamps
    end
  end
end
