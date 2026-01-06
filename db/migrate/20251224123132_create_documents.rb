class CreateDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :documents do |t|
      t.string :title
      t.string :document_type
      t.string :state
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end
  end
end
