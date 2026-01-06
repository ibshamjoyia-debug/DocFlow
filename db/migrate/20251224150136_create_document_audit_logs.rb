class CreateDocumentAuditLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :document_audit_logs do |t|
      t.references :document, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :action
      t.string :from_state
      t.string :to_state
      t.string :metadata

      t.timestamps
    end
  end
end
