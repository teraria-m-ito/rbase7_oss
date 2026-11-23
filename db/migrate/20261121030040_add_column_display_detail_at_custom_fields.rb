class AddColumnDisplayDetailAtCustomFields < ActiveRecord::Migration[7.0]
  def change
    add_column :custom_fields, :display_detail, :boolean, comment: "詳細画面表示"
  end
end
