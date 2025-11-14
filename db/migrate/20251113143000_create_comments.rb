class CreateComments < ActiveRecord::Migration[7.1]
    def change
      create_table :comments do |t|
        t.text :body
        t.string :commentable_type, null: false
        t.bigint :commentable_id, null: false
  
        t.timestamps
      end
  
      add_index :comments, [:commentable_type, :commentable_id]
    end
  end
  