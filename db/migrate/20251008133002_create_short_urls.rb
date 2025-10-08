class CreateShortUrls < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :api_token
      t.timestamps
    end
    add_index :users, :api_token, unique: true
    add_index :users, :email, unique: true
  end
end
