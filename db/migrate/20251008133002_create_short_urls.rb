class CreateShortUrls < ActiveRecord::Migration[7.1]
  def change
    create_table :short_urls do |t|
      t.string :original_url, null: false
      t.string :short_code, null: false
      t.integer :visits_count, default: 0, null: false
      t.timestamps
    end
    add_index :short_urls, :short_code, unique: true
  end
end
